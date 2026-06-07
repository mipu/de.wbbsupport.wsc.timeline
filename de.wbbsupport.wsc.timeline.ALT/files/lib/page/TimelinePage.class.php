<?php

declare(strict_types=1);

namespace wcf\page;

use wcf\data\timeline\category\TimelineCategoryList;
use wcf\system\WCF;

/**
 * Shows the timeline page.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 */
class TimelinePage extends AbstractPage
{
    /**
     * @inheritDoc
     */
    public $templateName = 'timeline';

    /**
     * List of timeline categories.
     */
    public array $categories = [];

    /**
     * @inheritDoc
     */
    public function readData(): void
    {
        parent::readData();

        // Load all categories with their timeline entries
        $categoryList = new TimelineCategoryList();
        $categoryList->sqlOrderBy = 'position ASC';
        $categoryList->readObjects();

        $this->categories = $categoryList->getObjects();
    }

    /**
     * @inheritDoc
     */
    public function assignVariables(): void
    {
        parent::assignVariables();

        WCF::getTPL()->assign([
            'categories' => $this->categories,
            'objects' => count($this->categories) > 0,
        ]);
    }
}
