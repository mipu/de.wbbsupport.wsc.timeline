<?php

declare(strict_types=1);

namespace wcf\data\timeline;

use wcf\data\DatabaseObjectEditor;

/**
 * Database editor class for timeline entries.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 *
 * @mixin Timeline
 */
class TimelineEditor extends DatabaseObjectEditor
{
    protected static $baseClass = Timeline::class;
}
