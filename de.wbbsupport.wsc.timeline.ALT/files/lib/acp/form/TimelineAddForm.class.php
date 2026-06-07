<?php

declare(strict_types=1);

namespace wcf\acp\form;

use wcf\data\timeline\TimelineAction;
use wcf\data\timeline\category\TimelineCategoryList;
use wcf\form\MessageForm;
use wcf\system\exception\UserInputException;
use wcf\system\html\input\HtmlInputProcessor;
use wcf\system\WCF;
use wcf\util\StringUtil;
use DateTime;

/**
 * Shows the form to add a new timeline entry.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 */
class TimelineAddForm extends MessageForm
{
    public $activeMenuItem = 'wcf.acp.menu.link.timeline.add';

    public $neededPermissions = ['admin.content.timeline.canManageTimeline'];

    public $messageObjectType = 'de.wbbsupport.wsc.timeline.content';

    public $action = 'add';

    public string $iconName = 'star';

    public string $iconColor = 'rgba(255, 235, 59, 1)';

    public string $badgeColor = 'rgba(255, 255, 255, 0)';

    public string $date = '';

    public ?DateTime $timeObj = null;

    public $htmlInputProcessor;

    public int $isHighlight = 0;

    public int $categoryID = 0;

    /**
     * Reads form parameters.
     */
    public function readFormParameters(): void
    {
        parent::readFormParameters();

        if (isset($_POST['iconName'])) {
            $this->iconName = StringUtil::trim($_POST['iconName']);
        }
        if (isset($_POST['iconColor'])) {
            $hex = StringUtil::trim($_POST['iconColor']);
            $this->iconColor = $this->hexToRgba($hex);
        }
        if (isset($_POST['badgeColor'])) {
            $hex = StringUtil::trim($_POST['badgeColor']);
            $this->badgeColor = $this->hexToRgba($hex);
        }
        if (isset($_POST['date'])) {
            $this->date = $_POST['date'];
            $this->timeObj = DateTime::createFromFormat('Y-m-d', $this->date);
        }
        if (isset($_POST['isHighlight'])) {
            $this->isHighlight = (int)$_POST['isHighlight'];
        }
        if (isset($_POST['categoryID'])) {
            $this->categoryID = (int)$_POST['categoryID'];
        }
    }

    /**
     * Converts hex color to rgba format.
     */
    private function hexToRgba(string $hex): string
    {
        $hex = ltrim($hex, '#');
        if (strlen($hex) === 6) {
            $r = hexdec(substr($hex, 0, 2));
            $g = hexdec(substr($hex, 2, 2));
            $b = hexdec(substr($hex, 4, 2));
            return "rgba({$r}, {$g}, {$b}, 1)";
        }
        return "rgba(255, 235, 59, 1)";
    }

    /**
     * Validates the form.
     */
    public function validate(): void
    {
        parent::validate();

        if (empty($this->categoryID)) {
            throw new UserInputException('categoryID');
        }
        if (empty($this->date)) {
            throw new UserInputException('date');
        }
        if (!$this->timeObj) {
            throw new UserInputException('date', 'invalid');
        }
    }

    /**
     * Saves the form.
     */
    public function save(): void
    {
        parent::save();

        $this->objectAction = new TimelineAction([], 'create', [
            'data' => array_merge($this->additionalFields, [
                'title' => $this->subject,
                'categoryID' => $this->categoryID,
                'iconName' => $this->iconName,
                'iconColor' => $this->iconColor,
                'badgeColor' => $this->badgeColor,
                'date' => $this->timeObj->getTimestamp(),
                'content' => $this->text,
                'isHighlight' => $this->isHighlight,
            ]),
            'htmlInputProcessor' => $this->htmlInputProcessor,
        ]);
        $this->objectAction->executeAction();

        $this->saved();

        $this->subject = $this->iconName = $this->iconColor = $this->badgeColor = $this->date = $this->text = '';
        $this->isHighlight = 0;
        $this->categoryID = 0;

        WCF::getTPL()->assign('success', true);
    }

    /**
     * Assigns variables to the template.
     */
    public function assignVariables(): void
    {
        parent::assignVariables();

        $categoryList = new TimelineCategoryList();
        $categoryList->sqlOrderBy = 'position ASC';
        $categoryList->readObjects();

        WCF::getTPL()->assign([
            'iconName' => $this->iconName,
            'iconColor' => $this->iconColor,
            'badgeColor' => $this->badgeColor,
            'date' => $this->date,
            'isHighlight' => $this->isHighlight,
            'categoryID' => $this->categoryID,
            'categories' => $categoryList->getObjects(),
        ]);
    }
}
