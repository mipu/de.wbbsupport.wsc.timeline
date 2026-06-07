<div class="activityContainer">
{foreach from=$eventList item=event}
<div id="activity-entry" class="activity {if $__wcf->getUserProfileHandler()->isIgnoredUser($event->getUserProfile()->userID, 2)} ignoredUserContent{/if}">

			<div class="activity-date">
				{@$event->time|time}
			</div>

			<div class="activity-icon">
				{user object=$event->getUserProfile() type='avatar48' ariaHidden='true' tabindex='-1'}
			</div>

			<div class="activity-content-container">
				<div class="activity-content">

					<div class="activity-title">
						
					<sup>{user object=$event->getUserProfile()}	</sup> {@$event->getTitle()}
					
					</div>

					{if $event->getDescription() !== ''}
					<div class="activity-text {if !$event->isRawHtml()} htmlContent{/if}">
						{@$event->getDescription()}
					</div>
					<div class="activity-badge">
					<small class="badge containerContentType">{lang}wcf.user.recentActivity.{@$event->getObjectTypeName()}{/lang}</small>
					</div>
{/if}

				</div>
			</div>
		</div>
	{/foreach}
</div>
<script data-relocate="true">
	(function () {
		var $activity = $('.activity');

		//hide activity blocks which are outside the viewport
		$activity.each(function () {
			if ($(this).offset().top > $(window).scrollTop() + $(window).height() * 0.75) {
				$(this).find('.activity-icon, .activity-content-container, .activity-date').addClass('hidden');
			}
		});

		//on scolling, show/animate activity blocks when enter the viewport
		$(window).on('scroll', function () {
			$activity.each(function () {
				if ($(this).offset().top <= $(window).scrollTop() + $(window).height() * 0.75 && $(this).find('.activity-icon').hasClass('hidden')) {
					$(this).find('.activity-icon, .activity-content-container, .activity-date').removeClass('hidden').addClass('slide-in-up');
				}
			});
		});
	})();
</script>



	

