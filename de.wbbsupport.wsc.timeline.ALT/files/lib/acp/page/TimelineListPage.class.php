<?php

declare(strict_types=1);

namespace wcf\acp\page;

use wcf\data\timeline\TimelineList;
use wcf\page\SortablePage;
use wcf\system\WCF;
use wcf\util\StringUtil;

/**
 * Shows a list of timeline entries.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 */
class TimelineListPage extends SortablePage
{
    public $activeMenuItem = 'wcf.acp.menu.link.timeline.list';

    public $neededPermissions = ['admin.content.timeline.canManageTimeline'];

    public $defaultSortField = 'date';

    public $validSortFields = ['timelineID', 'title', 'date'];

    public $objectListClassName = TimelineList::class;

    public string $search = '';

    /**
     * Reads parameters.
     */
    public function readParameters(): void
    {
        parent::readParameters();

        if (isset($_REQUEST['search'])) {
            $this->search = StringUtil::trim($_REQUEST['search']);
        }
    }

    /**
     * Initializes the object list.
     */
    protected function initObjectList(): void
    {
        parent::initObjectList();

        if ($this->search !== '') {
            $this->objectList->getConditionBuilder()->add('timeline.title LIKE ?', [$this->search . '%']);
        }
    }

    /**
     * Assigns variables to the template.
     */
    public function assignVariables(): void
    {
        parent::assignVariables();

        WCF::getTPL()->assign([
            'search' => $this->search,
        ]);
    }
}
