{include file='header' pageTitle='wcf.acp.timeline.category.'|concat:$action}

<header class="contentHeader">
	<div class="contentHeaderTitle">
		<h1 class="contentTitle">{lang}wcf.acp.timeline.category.{$action}{/lang}</h1>
	</div>

	<nav class="contentHeaderNavigation">
		<ul>
			<li><a href="{link controller='TimelineCategoryList'}{/link}" class="button">{icon name='list'} <span>{lang}wcf.acp.menu.link.timeline.category.list{/lang}</span></a></li>

			{event name='contentHeaderNavigation'}
		</ul>
	</nav>
</header>

{include file='formError'}

{if $success|isset}
	<p class="success">{lang}wcf.global.success.{$action}{/lang}</p>
{/if}

<form method="post" action="{if $action == 'add'}{link controller='TimelineCategoryAdd'}{/link}{else}{link controller='TimelineCategoryEdit' id=$category->categoryID}{/link}{/if}">
	<div class="section">

		<dl{if $errorField == 'categoryName'} class="formError"{/if}>
			<dt><label for="categoryName">{lang}wcf.acp.timeline.category.name{/lang}</label></dt>
			<dd>
				<input type="text" id="categoryName" name="categoryName" value="{$categoryName}" required autofocus class="long">
				{if $errorField == 'categoryName'}
					<small class="innerError">
						{if $errorType == 'empty'}
							{lang}wcf.global.form.error.empty{/lang}
						{/if}
					</small>
				{/if}
			</dd>
		</dl>

		<dl>
			<dt><label>{lang}wcf.acp.timeline.category.displayMode{/lang}</label></dt>
			<dd>
				<label><input type="radio" name="displayMode" value="icon"{if $displayMode == 'icon'} checked{/if}> {lang}wcf.acp.timeline.displayMode.icon{/lang}</label>
				<label><input type="radio" name="displayMode" value="date"{if $displayMode == 'date'} checked{/if}> {lang}wcf.acp.timeline.displayMode.date{/lang}</label>
				<small>{lang}wcf.acp.timeline.category.displayMode.description{/lang}</small>
			</dd>
		</dl>

		<dl>
			<dt><label for="position">{lang}wcf.acp.timeline.category.position{/lang}</label></dt>
			<dd>
				<input type="number" id="position" name="position" value="{$position}" min="0" class="small">
				<small>{lang}wcf.acp.timeline.category.position.description{/lang}</small>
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

{include file='footer'}
