<?php

declare(strict_types=1);

namespace wcf\data\timeline;

use wcf\data\DatabaseObjectList;

/**
 * Database list class for timeline entries.
 *
 * @author           WBB Support
 * @copyright        2017-2026 WBB Support
 * @license          All rights reserved
 */
class TimelineList extends DatabaseObjectList
{
    protected static $baseClass = Timeline::class;
}
