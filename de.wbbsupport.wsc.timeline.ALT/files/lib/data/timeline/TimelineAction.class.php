<?php

declare(strict_types=1);

namespace wcf\data\timeline;

use wcf\data\AbstractDatabaseObjectAction;
use wcf\system\database\util\PreparedStatementConditionBuilder;
use wcf\system\exception\UserInputException;
use wcf\system\message\embedded\object\MessageEmbeddedObjectManager;
use wcf\system\WCF;

/**
 * Database action class for timeline entries.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 *
 * @method TimelineEditor[] getObjects()
 */
class TimelineAction extends AbstractDatabaseObjectAction
{
    protected $className = TimelineEditor::class;

    protected $permissionsDelete = ['admin.content.timeline.canManageTimeline'];

    protected $permissionsUpdate = ['admin.content.timeline.canManageTimeline'];

    protected $requireACP = ['delete', 'getSearchResultList', 'search', 'update'];

    /**
     * Creates a new timeline entry.
     *
     * @return Timeline
     */
    public function create()
    {
        $timeline = parent::create();

        // Save embedded objects
        if (!empty($this->parameters['htmlInputProcessor'])) {
            $this->parameters['htmlInputProcessor']->setObjectID($timeline->timelineID);
            if (MessageEmbeddedObjectManager::getInstance()->registerObjects($this->parameters['htmlInputProcessor'])) {
                $timelineEditor = new TimelineEditor($timeline);
                $timelineEditor->update(['hasEmbeddedObjects' => 1]);
            }
        }

        return $timeline;
    }

    /**
     * Updates timeline entries.
     */
    public function update(): void
    {
        parent::update();

        if (!empty($this->parameters['htmlInputProcessor'])) {
            $timelines = $this->getObjects();
            foreach ($timelines as $timeline) {
                // Save embedded objects
                $this->parameters['htmlInputProcessor']->setObjectID($timeline->timelineID);
                if ($timeline->hasEmbeddedObjects != MessageEmbeddedObjectManager::getInstance()->registerObjects($this->parameters['htmlInputProcessor'])) {
                    $timeline->update(['hasEmbeddedObjects' => $timeline->hasEmbeddedObjects ? 0 : 1]);
                }
            }
        }
    }

    /**
     * Validates the getSearchResultList action.
     */
    public function validateGetSearchResultList(): void
    {
        $this->readString('searchString', false, 'data');

        if (isset($this->parameters['data']['excludedSearchValues']) && !is_array($this->parameters['data']['excludedSearchValues'])) {
            throw new UserInputException('excludedSearchValues');
        }
    }

    /**
     * Returns a list of timeline entries matching the search string.
     *
     * @return array
     */
    public function getSearchResultList()
    {
        $excludedSearchValues = [];
        if (isset($this->parameters['data']['excludedSearchValues'])) {
            $excludedSearchValues = $this->parameters['data']['excludedSearchValues'];
        }
        $list = [];

        $conditionBuilder = new PreparedStatementConditionBuilder();
        $conditionBuilder->add("title LIKE ?", [$this->parameters['data']['searchString'] . '%']);
        if (!empty($excludedSearchValues)) {
            $conditionBuilder->add("timelineID NOT IN (?)", [$excludedSearchValues]);
        }

        $sql = "SELECT	timelineID, title
			FROM	wcf" . WCF_N . "_timeline
			" . $conditionBuilder;
        $statement = WCF::getDB()->prepareStatement($sql, 5);
        $statement->execute($conditionBuilder->getParameters());
        while ($row = $statement->fetchArray()) {
            $list[] = [
                'label' => $row['title'],
                'objectID' => $row['timelineID'],
            ];
        }

        return $list;
    }
}
