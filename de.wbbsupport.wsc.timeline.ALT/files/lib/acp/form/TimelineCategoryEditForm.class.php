<?php

declare(strict_types=1);

namespace wcf\acp\form;

use wcf\data\timeline\category\TimelineCategory;
use wcf\data\timeline\category\TimelineCategoryAction;
use wcf\form\AbstractForm;
use wcf\system\exception\IllegalLinkException;
use wcf\system\WCF;

/**
 * Shows the form to edit a timeline category.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 */
class TimelineCategoryEditForm extends TimelineCategoryAddForm
{
    public $activeMenuItem = 'wcf.acp.menu.link.timeline.category';

    public $action = 'edit';

    public int $categoryID = 0;

    public ?TimelineCategory $categoryObj = null;

    /**
     * Reads parameters.
     */
    public function readParameters(): void
    {
        parent::readParameters();

        if (isset($_REQUEST['id'])) {
            $this->categoryID = (int)$_REQUEST['id'];
        }
        $this->categoryObj = new TimelineCategory($this->categoryID);
        if (!$this->categoryObj->categoryID) {
            throw new IllegalLinkException();
        }
    }

    /**
     * Reads the data for edit.
     */
    public function readData(): void
    {
        parent::readData();

        if (empty($_POST)) {
            $this->categoryName = $this->categoryObj->categoryName;
            $this->displayMode = $this->categoryObj->displayMode;
            $this->position = $this->categoryObj->position;
        }
    }

    /**
     * Saves the form.
     */
    public function save(): void
    {
        parent::save();

        $this->objectAction = new TimelineCategoryAction([$this->categoryID], 'update', [
            'data' => [
                'categoryName' => $this->categoryName,
                'displayMode' => $this->displayMode,
                'position' => $this->position,
            ],
        ]);

        $this->objectAction->executeAction();

        $this->saved();

        WCF::getTPL()->assign('success', true);
    }

    /**
     * Assigns variables to the template.
     */
    public function assignVariables(): void
    {
        parent::assignVariables();

        WCF::getTPL()->assign([
            'category' => $this->categoryObj,
        ]);
    }
}
