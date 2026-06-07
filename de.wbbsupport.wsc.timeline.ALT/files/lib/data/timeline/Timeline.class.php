<?php

declare(strict_types=1);

namespace wcf\data\timeline;

use wcf\data\DatabaseObject;
use wcf\system\html\output\HtmlOutputProcessor;
use wcf\system\message\embedded\object\MessageEmbeddedObjectManager;
use wcf\system\WCF;

/**
 * Represents a timeline entry.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 *
 * @property-read int $timelineID
 * @property-read int $categoryID
 * @property-read string $title
 * @property-read string $content
 * @property-read string $iconName
 * @property-read string $iconColor
 * @property-read string $badgeColor
 * @property-read int $date
 * @property-read int $isHighlight
 * @property-read int $hasEmbeddedObjects
 */
class Timeline extends DatabaseObject
{
    protected static $databaseTableName = 'timeline';

    protected static $databaseTableIndexName = 'timelineID';

    /**
     * Returns the timeline's formatted content.
     */
    public function getFormattedContent(): string
    {
        $processor = new HtmlOutputProcessor();

        if ($this->hasEmbeddedObjects) {
            MessageEmbeddedObjectManager::getInstance()->loadObjects(
                'de.wbbsupport.wsc.timeline.content',
                [$this->timelineID]
            );
        }

        $processor->process($this->content, 'de.wbbsupport.wsc.timeline.content', $this->timelineID);

        return $processor->getHtml();
    }

    /**
     * Returns true if the active user can delete this timeline entry.
     */
    public function canDelete(): bool
    {
        return WCF::getSession()->getPermission('admin.content.timeline.canManageTimeline') ?? false;
    }

    /**
     * Returns true if this timeline entry is highlighted.
     */
    public function isHighlighted(): bool
    {
        return $this->isHighlight == 1;
    }
}
