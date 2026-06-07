{include file='header'}

{if $categories|count}
	<div class="section sectionContainerList">
		<div class="activityContainer">
			{foreach from=$categories item=category}
				<h2 class="timelineCategoryTitle">{$category->categoryName}</h2>

				{if $category->displayMode == 'date'}
					{* Date Timeline - Radio Button Toggle *}
					<ul class="timelineList">
						{foreach from=$category->getTimelineEntries() item=timeline name=timeline}
							<li class="timelineItem">
								<input class='radio' id='timeline-{$timeline->timelineID}' name='timeline-{$category->categoryID}' type='radio'>
								<div class="relative">
									<label for='timeline-{$timeline->timelineID}'>{$timeline->title}</label>
									<span class='date'>{$timeline->date|date:TIMELINE_DEFAULT_DATE_FORMAT}</span>
									<span class='circle'></span>
								</div>
								<div class='content'>
									{if $timeline->content}
										<div class="timelineContent htmlContent">
											{@$timeline->getFormattedContent()}
										</div>
									{/if}
								</div>
							</li>
						{/foreach}
					</ul>
				{else}
					{* Icon Timeline - Animated Scroll *}
					<div class="timeline">
						{foreach from=$category->getTimelineEntries() item=timeline}
							<div class="activity{if $timeline->isHighlighted()} highlighted{/if}">
								<div class="activity-date">
									{$timeline->date|date:TIMELINE_DEFAULT_DATE_FORMAT}
								</div>

								<div class="activity-icon" style="color: {$timeline->iconColor}; border-color: {$timeline->badgeColor}; box-shadow: 0 0 0 4px {$timeline->badgeColor};">
									{icon size=48 name=$timeline->iconName}
								</div>

								<div class="activity-content-container">
									<div class="activity-content">
										<div class="activity-title">
											{$timeline->title}
										</div>

										{if $timeline->content}
											<div class="activity-text htmlContent">
												{@$timeline->getFormattedContent()}
											</div>
										{/if}
									</div>
								</div>
							</div>
						{/foreach}
					</div>
				{/if}
			{/foreach}
		</div>
	</div>
{else}
	<p class="info">{lang}wcf.global.noItems{/lang}</p>
{/if}

{include file='footer'}

<script data-relocate="true">
{literal}
	(function () {
		// Check first radio button in each group
		var radioGroups = {};
		document.querySelectorAll('input[type="radio"]').forEach(function (radio) {
			var name = radio.getAttribute('name');
			if (!radioGroups[name]) {
				radioGroups[name] = radio;
				radio.checked = true;
			}
		});

		var $activity = document.querySelectorAll('.activity');

		//hide activity blocks which are outside the viewport
		$activity.forEach(function (element) {
			if (element.offsetTop > window.scrollY + window.innerHeight * 0.75) {
				element.querySelectorAll('.activity-icon, .activity-content-container, .activity-date').forEach(function (el) {
					el.classList.add('hidden');
				});
			}
		});

		//on scrolling, show/animate activity blocks when enter the viewport
		window.addEventListener('scroll', function () {
			$activity.forEach(function (element) {
				if (element.offsetTop <= window.scrollY + window.innerHeight * 0.75 && element.querySelector('.activity-icon').classList.contains('hidden')) {
					element.querySelectorAll('.activity-icon, .activity-content-container, .activity-date').forEach(function (el) {
						el.classList.remove('hidden');
						el.classList.add('slide-in-up');
					});
				}
			});
		});
	})();
{/literal}
</script>
