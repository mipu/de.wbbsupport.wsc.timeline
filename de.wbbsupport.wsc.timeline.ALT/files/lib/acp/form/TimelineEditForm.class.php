<?php

declare(strict_types=1);

namespace wcf\acp\form;

use wcf\data\timeline\Timeline;
use wcf\data\timeline\TimelineAction;
use wcf\form\MessageForm;
use wcf\system\exception\IllegalLinkException;
use wcf\system\WCF;
use wcf\util\DateUtil;

/**
 * Shows the form to edit a timeline entry.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 */
class TimelineEditForm extends TimelineAddForm
{
    public $activeMenuItem = 'wcf.acp.menu.link.timeline';

    public $neededPermissions = ['admin.content.timeline.canManageTimeline'];

    public $action = 'edit';

    public int $timelineID = 0;

    public ?Timeline $timelineObj = null;

    /**
     * Reads parameters.
     */
    public function readParameters(): void
    {
        parent::readParameters();

        if (isset($_REQUEST['id'])) {
            $this->timelineID = (int)$_REQUEST['id'];
        }
        $this->timelineObj = new Timeline($this->timelineID);
        if (!$this->timelineObj->timelineID) {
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
            $this->subject = $this->timelineObj->title;
            $this->iconName = $this->timelineObj->iconName;
            $this->iconColor = $this->rgbaToHex($this->timelineObj->iconColor);
            $this->badgeColor = $this->rgbaToHex($this->timelineObj->badgeColor);
            $dateTime = DateUtil::getDateTimeByTimestamp($this->timelineObj->date);
            $dateTime->setTimezone(WCF::getUser()->getTimeZone());
            $this->date = $dateTime->format('Y-m-d');
            $this->text = $this->timelineObj->content;
            $this->isHighlight = $this->timelineObj->isHighlight ? 1 : 0;
            $this->categoryID = $this->timelineObj->categoryID;
        }
    }

    /**
     * Converts rgba color to hex format.
     */
    private function rgbaToHex(string $rgba): string
    {
        if (preg_match('/rgba?\((\d+),\s*(\d+),\s*(\d+)/', $rgba, $matches)) {
            $r = str_pad(dechex((int)$matches[1]), 2, '0', STR_PAD_LEFT);
            $g = str_pad(dechex((int)$matches[2]), 2, '0', STR_PAD_LEFT);
            $b = str_pad(dechex((int)$matches[3]), 2, '0', STR_PAD_LEFT);
            return "#{$r}{$g}{$b}";
        }
        return '#ffeb3b';
    }

    /**
     * Saves the form.
     */
    public function save(): void
    {
        parent::save();

        $this->objectAction = new TimelineAction([$this->timelineID], 'update', [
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

        WCF::getTPL()->assign('success', true);
    }

    /**
     * Assigns variables to the template.
     */
    public function assignVariables(): void
    {
        parent::assignVariables();

        WCF::getTPL()->assign([
            'timeline' => $this->timelineObj,
        ]);
    }
}
