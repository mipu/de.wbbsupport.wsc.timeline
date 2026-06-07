<?php

declare(strict_types=1);

namespace wcf\acp\page;

use wcf\data\timeline\category\TimelineCategoryList;
use wcf\page\SortablePage;

/**
 * Shows the list of timeline categories.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 */
class TimelineCategoryListPage extends SortablePage
{
    public $activeMenuItem = 'wcf.acp.menu.link.timeline.category.list';

    public $neededPermissions = ['admin.content.timeline.canManageTimeline'];

    public $defaultSortField = 'position';

    public $validSortFields = ['categoryID', 'categoryName', 'position'];

    public $objectListClassName = TimelineCategoryList::class;
}
