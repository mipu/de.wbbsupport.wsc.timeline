<?php

declare(strict_types=1);

namespace wcf\data\timeline\category;

use wcf\data\AbstractDatabaseObjectAction;

/**
 * Executes category-related actions.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 *
 * @method  TimelineCategory        create()
 * @method  TimelineCategoryEditor  getSingleObject()
 * @method  TimelineCategoryEditor[]  getObjects()
 */
class TimelineCategoryAction extends AbstractDatabaseObjectAction
{
    protected $className = TimelineCategoryEditor::class;

    protected $permissionsCreate = ['admin.content.timeline.canManageTimeline'];
    protected $permissionsDelete = ['admin.content.timeline.canManageTimeline'];
    protected $permissionsUpdate = ['admin.content.timeline.canManageTimeline'];
}
