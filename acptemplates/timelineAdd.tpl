{include file='header' pageTitle='wcf.acp.timeline.'|concat:$action}

{include file='colorPickerJavaScript'}

<header class="contentHeader">
	<div class="contentHeaderTitle">
		<h1 class="contentTitle">{lang}wcf.acp.timeline.{$action}{/lang}</h1>
	</div>

	<nav class="contentHeaderNavigation">
		<ul>
			<li><a href="{link controller='TimelineList'}{/link}" class="button">{icon name='list'} <span>{lang}wcf.acp.menu.link.timeline.list{/lang}</span></a></li>

			{event name='contentHeaderNavigation'}
		</ul>
	</nav>
</header>

{include file='formError'}

{if $success|isset}
	<p class="success">{lang}wcf.global.success.{$action}{/lang}</p>
{/if}

<form method="post" action="{if $action == 'add'}{link controller='TimelineAdd'}{/link}{else}{link controller='TimelineEdit' id=$timeline->timelineID}{/link}{/if}">
	<div class="section">

		<dl{if $errorField == 'subject'} class="formError"{/if}>
			<dt><label for="subject">{lang}wcf.global.title{/lang}</label></dt>
			<dd>
				<input type="text" id="subject" name="subject" value="{$subject}" required autofocus class="long">
				{if $errorField == 'subject'}
					<small class="innerError">
						{if $errorType == 'empty'}
							{lang}wcf.global.form.error.empty{/lang}
						{/if}
					</small>
				{/if}
			</dd>
		</dl>

		<dl>
			<dt>{lang}wcf.acp.trophy.type.badge{/lang}</dt>
			<dd>
				<div class="timelinePreviewContainer" style="display: flex; align-items: center; gap: 30px;">
					<div class="timelinePreview" style="display: flex; flex-direction: column; align-items: center;">
						<div class="timelineIconPreview" style="
							width: 64px;
							height: 64px;
							border-radius: 50%;
							display: flex;
							align-items: center;
							justify-content: center;
							border: 3px solid;
							background-color: var(--wcfPageBackground);
							margin-bottom: 10px;
							color: {$iconColor};
							border-color: {$badgeColor};
						">
							{if $iconName}{icon size=48 name=$iconName}{else}{icon size=48 name='star'}{/if}
						</div>
						<small style="text-align: center; color: var(--wcfContentDimmedText);">{lang}wcf.global.preview{/lang}</small>
					</div>
				</div>
			</dd>
		</dl>

		<fieldset>
			<legend>{lang}wcf.acp.timeline.iconSettings{/lang}</legend>
			<dl>
				<dt><label for="iconName">{lang}wcf.acp.trophy.badge.iconName{/lang}</label></dt>
				<dd>
					<div class="inputAddon">
						<input type="text" id="iconName" name="iconName" value="{$iconName}" class="long" placeholder="z.B. star, heart, trophy" readonly>
						<button type="button" id="jsIconPickerButton" class="button inputAddonButton">{icon name='magnifying-glass'} {lang}wcf.global.fontAwesome.selectIcon{/lang}</button>
					</div>
				</dd>
			</dl>
		</fieldset>

		<fieldset>
			<legend>{lang}wcf.acp.timeline.colorSettings{/lang}</legend>
			<dl>
				<dt><label for="iconColor">{lang}wcf.acp.trophy.badge.iconColor{/lang}</label></dt>
				<dd>
					<input type="color" id="iconColor" name="iconColor" value="{if $iconColor}{$iconColor}{else}#ffeb3b{/if}" class="medium">
					<small>{lang}wcf.acp.timeline.iconColor.description{/lang}</small>
				</dd>
			</dl>

			<dl>
				<dt><label for="badgeColor">{lang}wcf.acp.trophy.badge.badgeColor{/lang}</label></dt>
				<dd>
					<input type="color" id="badgeColor" name="badgeColor" value="{if $badgeColor}{$badgeColor}{else}#ffffff{/if}" class="medium">
					<small>{lang}wcf.acp.timeline.badgeColor.description{/lang}</small>
				</dd>
			</dl>
		</fieldset>

		<dl{if $errorField == 'date'} class="formError"{/if}>
			<dt><label for="date">{lang}wcf.global.date{/lang}</label></dt>
			<dd>
				<input type="date" id="date" name="date" value="{$date}" class="small" required />
			</dd>
		</dl>

		<dl{if $errorField == 'categoryID'} class="formError"{/if}>
			<dt><label for="categoryID">{lang}wcf.acp.timeline.category{/lang}</label></dt>
			<dd>
				<select id="categoryID" name="categoryID" required>
					<option value="0">{lang}wcf.global.noSelection{/lang}</option>
					{foreach from=$categories item=category}
						<option value="{$category->categoryID}"{if $categoryID == $category->categoryID} selected{/if}>{$category->categoryName}</option>
					{/foreach}
				</select>
				{if $errorField == 'categoryID'}
					<small class="innerError">
						{if $errorType == 'empty'}
							{lang}wcf.global.form.error.empty{/lang}
						{/if}
					</small>
				{/if}
			</dd>
		</dl>

		<dl>
			<dt></dt>
			<dd>
				<label><input type="checkbox" id="isHighlight" name="isHighlight" value="1"{if $isHighlight} checked{/if}> {lang}wcf.global.isHighlight{/lang}</label>
			</dd>
		</dl>

		<dl{if $errorField == 'text'} class="formError"{/if}>
			<dt><label for="text">{lang}wcf.acp.page.content{/lang}</label></dt>
			<dd>
				<textarea name="text" id="text" class="wysiwygTextarea" data-disable-attachments="true" data-autosave="de.wbbsupport.wsc.timeline{if $action == 'edit'}.{$timeline->timelineID}{/if}.{$action|ucfirst}">{$text}</textarea>
				{include file='wysiwyg' wysiwygSelector='text'}

				{if $errorField == 'text'}
					<small class="innerError">
						{if $errorType == 'empty'}
							{lang}wcf.global.form.error.empty{/lang}
						{else}
							{lang}wcf.acp.page.content.error.{@$errorType}{/lang}
						{/if}
					</small>
				{/if}
			</dd>
		</dl>

		{event name='dataFields'}
	</div>

	{event name='sections'}

	<div class="formSubmit">
		<input type="submit" value="{lang}wcf.global.button.submit{/lang}" accesskey="s">
		{csrfToken}
	</div>
</form>

<script data-relocate="true">
{literal}
	const POPULAR_ICONS = [
		'star', 'heart', 'trophy', 'crown', 'medal', 'badge', 'award', 'gift',
		'check', 'checkmark', 'check-circle', 'circle-check', 'success', 'ok',
		'fire', 'flash', 'bolt', 'zap', 'rocket', 'airplane', 'target',
		'user', 'users', 'people', 'group', 'team', 'account', 'profile',
		'home', 'house', 'building', 'factory', 'school', 'hospital',
		'calendar', 'clock', 'time', 'hourglass', 'timer', 'watch',
		'book', 'bookmark', 'files', 'folder', 'archive', 'box',
		'money', 'dollar', 'euro', 'credit-card', 'wallet', 'coin',
		'phone', 'mobile', 'envelope', 'mail', 'message', 'chat', 'comment',
		'link', 'share', 'download', 'upload', 'refresh', 'reload', 'sync',
		'settings', 'gear', 'sliders', 'tools', 'wrench', 'hammer',
		'camera', 'image', 'photo', 'picture', 'gallery', 'video',
		'music', 'headphones', 'volume', 'speaker', 'microphone',
		'map', 'location', 'pin', 'navigation', 'compass', 'globe',
		'search', 'magnifying-glass', 'binoculars', 'eye', 'visibility',
		'lock', 'unlock', 'key', 'password', 'security', 'shield',
		'warning', 'alert', 'exclamation', 'info', 'question', 'help',
		'edit', 'pen', 'pencil', 'write', 'compose', 'document',
		'trash', 'delete', 'remove', 'close', 'times', 'x', 'xmark',
		'plus', 'add', 'minus', 'subtract', 'multiply', 'divide',
		'arrow-right', 'arrow-left', 'arrow-up', 'arrow-down',
		'thumbs-up', 'like', 'thumbs-down', 'dislike',
		'smile', 'frown', 'laugh', 'smiley', 'face-smile', 'happy'
	];

	function updateBadgePreview() {
		const previewDiv = document.querySelector('.timelineIconPreview');
		if (previewDiv) {
			const faIcon = previewDiv.querySelector('fa-icon');
			const iconName = document.getElementById('iconName').value;
			const iconColor = document.getElementById('iconColor').value;
			const badgeColor = document.getElementById('badgeColor').value;

			if (faIcon && iconName) {
				faIcon.setAttribute('name', iconName);
			}
			previewDiv.style.color = iconColor;
			previewDiv.style.borderColor = badgeColor;
		}
	}

	document.addEventListener('DOMContentLoaded', function() {
		// Icon Picker
		const iconPickerButton = document.getElementById('jsIconPickerButton');
		const iconNameInput = document.getElementById('iconName');

		if (iconPickerButton) {
			iconPickerButton.addEventListener('click', function(e) {
				e.preventDefault();
				openIconPicker();
			});
		}

		function openIconPicker() {
			const modal = document.createElement('div');
			modal.id = 'iconPickerModal';
			modal.style.cssText = `
				position: fixed;
				top: 0;
				left: 0;
				width: 100%;
				height: 100%;
				background: rgba(0, 0, 0, 0.6);
				display: flex;
				align-items: center;
				justify-content: center;
				z-index: 9999;
				backdrop-filter: blur(2px);
			`;

			const content = document.createElement('div');
			content.style.cssText = `
				background: var(--wcfPageBackground, white);
				border-radius: 8px;
				padding: 20px;
				max-width: 650px;
				width: 90%;
				max-height: 80vh;
				overflow-y: auto;
				box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
				border: 1px solid var(--wcfContentBorderColor, #e0e0e0);
				color: var(--wcfContentText, #333);
			`;

			content.innerHTML = `
				<h2 style="margin-top: 0; margin-bottom: 20px; color: var(--wcfHeadingText, #000); font-size: 1.5em;">Icon auswählen</h2>
				<input type="text" id="iconSearch" placeholder="Icons durchsuchen..." style="
					width: 100%;
					padding: 10px 12px;
					margin-bottom: 20px;
					border: 1px solid var(--wcfContentBorderColor, #ccc);
					border-radius: 4px;
					background: var(--wcfContentBackground, #f5f5f5);
					color: var(--wcfContentText, #333);
					box-sizing: border-box;
					font-size: 1em;
				">
				<div id="iconGrid" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(70px, 1fr)); gap: 10px; margin-bottom: 20px;"></div>
				<button type="button" id="iconPickerClose" class="button" style="width: 100%;">Schließen</button>
			`;

			modal.appendChild(content);
			document.body.appendChild(modal);

			const iconGrid = document.getElementById('iconGrid');
			const iconSearch = document.getElementById('iconSearch');
			const closeButton = document.getElementById('iconPickerClose');

			function renderIcons(icons = POPULAR_ICONS) {
				iconGrid.innerHTML = '';
				icons.forEach(iconName => {
					const iconDiv = document.createElement('div');
					iconDiv.style.cssText = `
						display: flex;
						flex-direction: column;
						align-items: center;
						justify-content: center;
						padding: 12px;
						border: 1px solid var(--wcfContentBorderColor, #ddd);
						border-radius: 4px;
						cursor: pointer;
						transition: all 0.2s ease;
						background: var(--wcfContentBackground, #f9f9f9);
					`;
					iconDiv.onmouseover = () => {
						iconDiv.style.background = 'var(--wcfHighlightBackground, #e3f2fd)';
						iconDiv.style.borderColor = 'var(--wcfHighlightBorderColor, #2196F3)';
						iconDiv.style.transform = 'translateY(-2px)';
						iconDiv.style.boxShadow = '0 2px 8px rgba(0, 0, 0, 0.1)';
					};
					iconDiv.onmouseout = () => {
						iconDiv.style.background = 'var(--wcfContentBackground, #f9f9f9)';
						iconDiv.style.borderColor = 'var(--wcfContentBorderColor, #ddd)';
						iconDiv.style.transform = 'translateY(0)';
						iconDiv.style.boxShadow = 'none';
					};
					iconDiv.onclick = () => {
						iconNameInput.value = iconName;
						// Update preview
						updateBadgePreview();
						document.body.removeChild(modal);
						document.getElementById('subject').focus();
					};

					const icon = document.createElement('fa-icon');
					icon.setAttribute('name', iconName);
					icon.setAttribute('size', '32');
					icon.style.color = 'var(--wcfContentText, #333)';

					const label = document.createElement('small');
					label.textContent = iconName;
					label.style.marginTop = '8px';
					label.style.fontSize = '0.75em';
					label.style.textAlign = 'center';
					label.style.color = 'var(--wcfContentDimmedText, #666)';
					label.style.wordBreak = 'break-word';

					iconDiv.appendChild(icon);
					iconDiv.appendChild(label);
					iconGrid.appendChild(iconDiv);
				});
			}

			renderIcons();

			iconSearch.addEventListener('input', function() {
				const query = this.value.toLowerCase();
				const filtered = POPULAR_ICONS.filter(icon => icon.includes(query));
				renderIcons(filtered.length > 0 ? filtered : POPULAR_ICONS);
			});

			closeButton.addEventListener('click', function(e) {
				e.preventDefault();
				document.body.removeChild(modal);
			});

			modal.addEventListener('click', function(e) {
				if (e.target === modal) {
					document.body.removeChild(modal);
				}
			});

			iconSearch.focus();
		}

		// Update preview on color change
		const iconColorInput = document.getElementById('iconColor');
		const badgeColorInput = document.getElementById('badgeColor');

		if (iconColorInput) {
			iconColorInput.addEventListener('change', updateBadgePreview);
			iconColorInput.addEventListener('input', updateBadgePreview);
		}

		if (badgeColorInput) {
			badgeColorInput.addEventListener('change', updateBadgePreview);
			badgeColorInput.addEventListener('input', updateBadgePreview);
		}

		// Initial preview update
		updateBadgePreview();
	});
{/literal}
</script>

{include file='footer'}
