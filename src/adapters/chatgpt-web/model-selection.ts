import { activateChatGptEffortMenu, parseChatGptEffortSliderState, parseChatGptModelAnnouncement, readChatGptModelAnnouncements } from "../../chatgpt-session";
import type { ChatGptWebAdapterEffort, ChatGptWebModelFamily } from "../../chatgpt-web-models";
import { ChatGptWebAdapterError } from "./adapter-error";

type EffortMenu = Awaited<ReturnType<typeof activateChatGptEffortMenu>>;

function familyError(family: ChatGptWebModelFamily, cause?: unknown): ChatGptWebAdapterError {
  return new ChatGptWebAdapterError(
    `ChatGPT model ${family} could not be selected and verified. The pending message was not sent. Check the model in the browser; if ChatGPT uses an unsupported language, select English in Settings → General → Language and reload it.`,
    { status: 400, errorType: "invalid_request_error", code: "model_version_unavailable", retryable: false, cause },
  );
}

// ChatGPT puts a localized retirement notice beside the model title in the same radio row.
const modelTitle = '> [data-menu-row-content] > div:only-of-type > span:first-child:not([hidden], [aria-hidden="true"])';
const noticeRow = '[role="menuitemradio"]:not([aria-label], [aria-labelledby])';

async function familyOption(menu: EffortMenu, family: ChatGptWebModelFamily, effort?: ChatGptWebAdapterEffort) {
  // The explicit picker lists Sol and Astra together, beside GPT-6.1. Select
  // the requested name before consulting the legacy shared-family selector.
  if (family === "6.2") {
    // 2026-11-23: GPT-6.2 Sol is served by "Latest" unless the picker also lists an explicit 6.2 row.
    // An account whose Latest still serves GPT-6 selects it here and then fails the announced-version
    // check, so 6.2 is never reported for a different model.
    const explicit = menu.menu.getByRole("menuitemradio", {
      name: /^(?:GPT[-\s]?)?6\.2(?:\s+Sol)?$/i, exact: true, includeHidden: true,
    });
    if (await explicit.count() > 0) return explicit;
  }
  if (family === "6") {
    const explicit = menu.menu.getByRole("menuitemradio", {
      name: effort === "max" ? /^GPT[-\s]?6\s+Astra$/i : /^GPT[-\s]?6\s+Sol$/i,
      exact: true, includeHidden: true,
    });
    if (await explicit.count() > 0) return explicit;
    // 2026-11-23 (#1007): the three-family picker lists "Latest" (now GPT-6.2) beside an explicit "6" row.
    // Matching both made the family look ambiguous. Prefer the explicit row so Latest never stands in for
    // GPT-6; the old picker, where only Latest names GPT-6, still falls through to it. Version and effort
    // are verified afterwards either way.
    const versioned = menu.menu.getByRole("menuitemradio", {
      name: /^(?:GPT[-\s]?)?6(?:\s+Astra)?(?:\s+Pro)?$/i,
      exact: true, includeHidden: true,
    });
    if (await versioned.count() > 0) return versioned;
  }
  if (family === "5.6") {
    const sol = menu.menu.getByRole("menuitemradio", {
      name: /^GPT[-\s]?5\.6\s+Sol(?:\s+Pro)?$/i, exact: true, includeHidden: true,
    }).or(menu.menu.locator(
      noticeRow + `:has(${modelTitle}:is(:text-is("GPT-5.6 Sol"), :text-is("GPT-5.6 Sol Pro")) + span:last-child)`,
    ));
    if (await sol.count() > 0) return sol;
    return menu.menu.getByRole("menuitemradio", {
      name: /^GPT[-\s]?5\.6$/i, exact: true, includeHidden: true,
    }).or(menu.menu.locator(noticeRow + `:has(${modelTitle}:text-is("GPT-5.6") + span:last-child)`));
  }
  return menu.menu.getByRole("menuitemradio", {
    // Simplified/Traditional Chinese and Japanese share 最新; Korean uses 최신.
    name: /^(?:Latest|最新|최신)$/i,
    exact: true,
    includeHidden: true,
  });
}

/** Model and effort are separate browser controls; a generic Pro label proves neither family. */
export async function selectChatGptModelFamily(
  menu: EffortMenu,
  family: ChatGptWebModelFamily,
  activate: () => Promise<EffortMenu>,
  effort?: ChatGptWebAdapterEffort,
): Promise<EffortMenu> {
  try {
    let option = await familyOption(menu, family, effort);
    if (await option.count() > 1) throw familyError(family);
    if (await option.count() === 1 && await option.getAttribute("aria-checked") === "true") return menu;
    // The attached radio rows are inert while this composer-owned advanced view is collapsed.
    const powerView = menu.menu.locator('[data-model-picker-view]');
    if (await powerView.count() === 1) {
      const view = await powerView.getAttribute("data-model-picker-view");
      if (view === "simple") {
        const trigger = powerView.locator('[data-model-picker-view-toggle="true"]:not([aria-hidden="true"])')
          .filter({ visible: true });
        if (await trigger.count() !== 1) throw familyError(family);
        await trigger.click({ timeout: 5_000 });
      } else if (view !== "advanced") throw familyError(family);
    } else {
      const trigger = menu.menu.locator('[role="menuitem"][aria-expanded][aria-hidden="false"]');
      if (await powerView.count() !== 0 || await trigger.count() !== 1) throw familyError(family);
      if (await trigger.getAttribute("aria-expanded") === "false") await trigger.click({ timeout: 5_000 });
    }
    option = await familyOption(menu, family, effort);
    if (family === "5.6" && !await option.isVisible()) {
      const advanced = menu.menu.locator(':scope[data-model-picker-view="advanced"], [data-model-picker-view="advanced"]');
      const collapsed = advanced.locator(
        '[role="menuitem"][aria-expanded="false"]:not([data-model-picker-view-toggle], [data-reasoning-slider])'
        + ':not([inert] *, [aria-hidden="true"] *)',
      ).filter({ visible: true });
      if (await collapsed.count() === 1) {
        if (await collapsed.getAttribute("data-radix-collection-item") !== null) {
          await collapsed.press("Enter", { timeout: 5_000 });
        } else {
          await collapsed.click({ timeout: 5_000 });
        }
        option = await familyOption(menu, family, effort);
      }
    }
    await option.waitFor({ state: "visible", timeout: 5_000 });
    if (await option.getAttribute("data-radix-collection-item") !== null) {
      await option.press("Enter", { timeout: 5_000 });
    } else {
      await option.click({ timeout: 5_000 });
    }
    // Choosing a family returns the open picker to its slider. Keep that surface:
    // Escape followed by an immediate reopen races the outgoing menu's cleanup.
    // Activation reuses the open menu and verifies its owner before returning it.
    const selected = await activate();
    const deadline = Date.now() + 1_000;
    do {
      const current = await familyOption(selected, family, effort);
      if (await current.count() > 1) throw familyError(family);
      if (await current.count() === 1 && await current.getAttribute("aria-checked") === "true") return selected;
      await new Promise(resolve => setTimeout(resolve, 50));
    } while (Date.now() < deadline);
    throw familyError(family);
  } catch (cause) {
    if (cause instanceof ChatGptWebAdapterError) throw cause;
    throw familyError(family, cause);
  }
}

export function chatGptModelFamilyMatches(
  descriptions: readonly string[],
  family: ChatGptWebModelFamily,
  effort: ChatGptWebAdapterEffort,
): boolean {
  // GPT-6 uses Sol below Pro and Astra at Pro. An old Latest picker can still use
  // 5.6 at lower efforts; that is not proof of an explicitly requested GPT-6 turn.
  const expectedName = family === "6" && effort === "max" ? "astra" : "sol";
  // Only labels observed in a real localized picker are listed (zh-CN: upstream #911); an
  // unknown translation stays unverified instead of being guessed.
  const expectedModes = {
    low: ["instant", "即时"], medium: ["medium", "中"], high: ["high", "高"],
    xhigh: ["extra high"], max: ["pro"],
  }[effort];
  const states = descriptions.flatMap(text => {
    const state = parseChatGptModelAnnouncement(text);
    return state ? [state] : [];
  });
  return states.length > 0 && states.every(state => state.version === family
    && (!state.name || state.name === expectedName)
    && (expectedModes.includes(state.mode.toLowerCase())
      || family === "6" && effort === "max" && state.name === "astra" && /^max$/i.test(state.mode)));
}

export async function assertChatGptModelFamily(
  menu: EffortMenu,
  family: ChatGptWebModelFamily,
  effort: ChatGptWebAdapterEffort,
  effortIndex: number,
  settleMs = 0,
): Promise<void> {
  const deadline = Date.now() + settleMs;
  do {
    const option = await familyOption(menu, family, effort);
    const checked = await option.count() === 1 && await option.getAttribute("aria-checked") === "true";
    const state = parseChatGptEffortSliderState(
      await menu.slider.getAttribute("aria-valuemin"), await menu.slider.getAttribute("aria-valuemax"),
      await menu.slider.getAttribute("aria-valuenow"),
    );
    const descriptions = await readChatGptModelAnnouncements(menu.slider);
    if (checked && state && state.value === state.min + effortIndex && chatGptModelFamilyMatches(descriptions, family, effort)) return;
    if (Date.now() >= deadline) break;
    await new Promise(resolve => setTimeout(resolve, 50));
  } while (true);
  throw familyError(family);
}
