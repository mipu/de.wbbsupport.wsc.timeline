<?php

declare(strict_types=1);

namespace wcf\data\timeline\category;

use wcf\data\DatabaseObjectEditor;

/**
 * Provides functions to edit timeline categories.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 *
 * @method  TimelineCategory    getDecoratedObject()
 * @mixin   TimelineCategory
 */
class TimelineCategoryEditor extends DatabaseObjectEditor
{
    protected static $baseClass = TimelineCategory::class;
}
