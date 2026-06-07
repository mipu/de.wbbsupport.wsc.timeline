<?php

declare(strict_types=1);

namespace wcf\data\timeline\category;

use wcf\data\DatabaseObject;
use wcf\data\timeline\TimelineList;
use wcf\system\WCF;

/**
 * Represents a timeline category.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 *
 * @property-read int $categoryID
 * @property-read string $categoryName
 * @property-read string $displayMode
 * @property-read int $position
 */
class TimelineCategory extends DatabaseObject
{
    protected static $databaseTableName = 'timeline_category';

    protected static $databaseTableIndexName = 'categoryID';

    private ?array $timelineEntries = null;

    /**
     * Returns all timeline entries for this category.
     */
    public function getTimelineEntries(): array
    {
        if ($this->timelineEntries === null) {
            $timelineList = new TimelineList();
            $timelineList->getConditionBuilder()->add('categoryID = ?', [$this->categoryID]);
            $timelineList->sqlOrderBy = 'date DESC';
            $timelineList->readObjects();
            $this->timelineEntries = $timelineList->getObjects();
        }
        return $this->timelineEntries;
    }
}
