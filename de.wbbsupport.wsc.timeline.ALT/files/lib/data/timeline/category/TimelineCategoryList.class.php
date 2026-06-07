<?php

declare(strict_types=1);

namespace wcf\data\timeline\category;

use wcf\data\DatabaseObjectList;

/**
 * Represents a list of timeline categories.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 *
 * @method  TimelineCategory        current()
 * @method  TimelineCategory[]      getObjects()
 * @method  TimelineCategory|null   search($objectID)
 * @property    TimelineCategory[] $objects
 */
class TimelineCategoryList extends DatabaseObjectList
{
    public $className = TimelineCategory::class;
}
