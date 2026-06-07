{include file='header'}

	<section class="section sectionContainerList">

{hascontent}
	<div class="paginationTop">
		{content}{pages print=true assign=pagesLinks controller="Timeline" link="pageNo=%d&sortField=$sortField&sortOrder=$sortOrder"}{/content}
	</div>
{/hascontent}

{if $objects|count}
	<div class="section timelineSection">
		{foreach from=$categories item=category}
			<div class="timelineCategory">
				<h2 class="timelineCategoryTitle">{$category->categoryName}</h2>
				<div class="timeline{if $category->displayMode == 'date'} timelineDate{/if}">
					{foreach from=$category->getTimelineEntries() item=timeline name=timeline}
						<article class="timelineItem{if $timeline->isHighlighted()} isHighlight{/if}" data-timeline-item>
							{if $category->displayMode == 'icon'}
								<div class="timelineContent timelineContentLeft">
									<time class="timelineDate" datetime="{$timeline->date|date:'c'}">{$timeline->date|date:TIMELINE_DEFAULT_DATE_FORMAT}</time>
									<h3 class="timelineTitle">{$timeline->title}</h3>
									{if $timeline->content}
										<div class="timelineText">
											{@$timeline->getFormattedContent()}
										</div>
									{/if}
								</div>
								<div class="timelineIcon" style="color: {$timeline->iconColor}; border-color: {$timeline->badgeColor};">
									{icon size=48 name=$timeline->iconName}
								</div>
								<div class="timelineContent timelineContentRight">
									<time class="timelineDate" datetime="{$timeline->date|date:'c'}">{$timeline->date|date:TIMELINE_DEFAULT_DATE_FORMAT}</time>
									<h3 class="timelineTitle">{$timeline->title}</h3>
									{if $timeline->content}
										<div class="timelineText">
											{@$timeline->getFormattedContent()}
										</div>
									{/if}
								</div>
							{else}
								<div class="timelineContent timelineDateOnly">
									<time class="timelineDate" datetime="{$timeline->date|date:'c'}">{$timeline->date|date:TIMELINE_DEFAULT_DATE_FORMAT}</time>
									<h3 class="timelineTitle">{$timeline->title}</h3>
									{if $timeline->content}
										<div class="timelineText">
											{@$timeline->getFormattedContent()}
										</div>
									{/if}
								</div>
							{/if}
						</article>
					{/foreach}
				</div>
			</div>
		{/foreach}
	</div>
{/if}
	</section>
	<footer class="contentFooter">
		{hascontent}
			<div class="paginationBottom">
				{content}{@$pagesLinks}{/content}
			</div>
		{/hascontent}
	</footer>

{if !$objects|count}
	<p class="info">{lang}wcf.global.noItems{/lang}</p>
{/if}

{include file='footer'}

<script data-relocate="true">
{literal}
	document.addEventListener('DOMContentLoaded', function() {
		const observerOptions = {
			threshold: 0.1,
			rootMargin: '0px 0px -100px 0px'
		};

		const observer = new IntersectionObserver(function(entries) {
			entries.forEach(entry => {
				if (entry.isIntersecting) {
					entry.target.classList.add('isVisible');
					observer.unobserve(entry.target);
				}
			});
		}, observerOptions);

		document.querySelectorAll('[data-timeline-item]').forEach(item => {
			observer.observe(item);
		});
	});
{/literal}
</script>
