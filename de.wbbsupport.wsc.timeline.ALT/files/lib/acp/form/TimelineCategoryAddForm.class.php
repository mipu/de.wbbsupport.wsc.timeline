<?php

declare(strict_types=1);

namespace wcf\acp\form;

use wcf\data\timeline\category\TimelineCategoryAction;
use wcf\form\AbstractForm;
use wcf\system\exception\UserInputException;
use wcf\system\WCF;
use wcf\util\StringUtil;

/**
 * Shows the form to add a new timeline category.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 */
class TimelineCategoryAddForm extends AbstractForm
{
    public $activeMenuItem = 'wcf.acp.menu.link.timeline.category.add';

    public $neededPermissions = ['admin.content.timeline.canManageTimeline'];

    public $action = 'add';

    public string $categoryName = '';

    public string $displayMode = 'icon';

    public int $position = 0;

    /**
     * Reads form parameters.
     */
    public function readFormParameters(): void
    {
        parent::readFormParameters();

        if (isset($_POST['categoryName'])) {
            $this->categoryName = StringUtil::trim($_POST['categoryName']);
        }
        if (isset($_POST['displayMode'])) {
            $mode = StringUtil::trim($_POST['displayMode']);
            if (in_array($mode, ['icon', 'date'])) {
                $this->displayMode = $mode;
            }
        }
        if (isset($_POST['position'])) {
            $this->position = (int)$_POST['position'];
        }
    }

    /**
     * Validates the form.
     */
    public function validate(): void
    {
        parent::validate();

        if (empty($this->categoryName)) {
            throw new UserInputException('categoryName');
        }
    }

    /**
     * Saves the form.
     */
    public function save(): void
    {
        parent::save();

        $this->objectAction = new TimelineCategoryAction([], 'create', [
            'data' => [
                'categoryName' => $this->categoryName,
                'displayMode' => $this->displayMode,
                'position' => $this->position,
            ],
        ]);
        $this->objectAction->executeAction();

        $this->saved();

        $this->categoryName = '';
        $this->displayMode = 'icon';
        $this->position = 0;

        WCF::getTPL()->assign('success', true);
    }

    /**
     * Assigns variables to the template.
     */
    public function assignVariables(): void
    {
        parent::assignVariables();

        WCF::getTPL()->assign([
            'categoryName' => $this->categoryName,
            'displayMode' => $this->displayMode,
            'position' => $this->position,
        ]);
    }
}
