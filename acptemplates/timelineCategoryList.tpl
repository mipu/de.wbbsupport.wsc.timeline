{include file='header' pageTitle='wcf.acp.timeline.category.list'}

<script data-relocate="true">
	require(['WoltLabSuite/Core/Acp/Ui/Object/Action/Delete'], function(ObjectActionDelete) {
		ObjectActionDelete.init('wcf\data\timeline\category\TimelineCategoryAction', '.jsTimelineCategoryRow');
	});
</script>

<header class="contentHeader">
	<div class="contentHeaderTitle">
		<h1 class="contentTitle">{lang}wcf.acp.timeline.category.list{/lang}</h1>
	</div>

	<nav class="contentHeaderNavigation">
		<ul>
			<li><a href="{link controller='TimelineCategoryAdd'}{/link}" class="button">{icon name='plus'} <span>{lang}wcf.acp.timeline.category.add{/lang}</span></a></li>

			{event name='contentHeaderNavigation'}
		</ul>
	</nav>
</header>

{include file='formError'}

{hascontent}
	<div class="paginationTop">
		{content}{pages print=true assign=pagesLinks controller="TimelineCategoryList" link="pageNo=%d&sortField=$sortField&sortOrder=$sortOrder"}{/content}
	</div>
{/hascontent}

{if $objects|count}
	<div class="section tabularBox">
		<table data-type="wcf\data\timeline\category\TimelineCategory" class="table jsClipboardContainer">
			<thead>
				<tr>
					<th class="columnIcon columnTimelineCategoryID{if $sortField == 'categoryID'} active {@$sortOrder}{/if}" colspan="2"><a href="{link controller='TimelineCategoryList'}pageNo={@$pageNo}&sortField=categoryID&sortOrder={if $sortField == 'categoryID' && $sortOrder == 'ASC'}DESC{else}ASC{/if}{/link}">{lang}wcf.global.objectID{/lang}</a></th>
					<th class="columnTitle{if $sortField == 'categoryName'} active {@$sortOrder}{/if}"><a href="{link controller='TimelineCategoryList'}pageNo={@$pageNo}&sortField=categoryName&sortOrder={if $sortField == 'categoryName' && $sortOrder == 'ASC'}DESC{else}ASC{/if}{/link}">{lang}wcf.acp.timeline.category.name{/lang}</a></th>
					<th class="columnText{if $sortField == 'displayMode'} active {@$sortOrder}{/if}"><a href="{link controller='TimelineCategoryList'}pageNo={@$pageNo}&sortField=displayMode&sortOrder={if $sortField == 'displayMode' && $sortOrder == 'ASC'}DESC{else}ASC{/if}{/link}">{lang}wcf.acp.timeline.category.displayMode{/lang}</a></th>
					<th class="columnDigits{if $sortField == 'position'} active {@$sortOrder}{/if}"><a href="{link controller='TimelineCategoryList'}pageNo={@$pageNo}&sortField=position&sortOrder={if $sortField == 'position' && $sortOrder == 'ASC'}DESC{else}ASC{/if}{/link}">{lang}wcf.acp.timeline.category.position{/lang}</a></th>

					{event name='columnHeads'}
				</tr>
			</thead>

			<tbody>
				{foreach from=$objects item=category}
					<tr class="jsTimelineCategoryRow jsClipboardObject">
						<td class="columnIcon">
							<a href="{link controller='TimelineCategoryEdit' id=$category->categoryID}{/link}" title="{lang}wcf.global.button.edit{/lang}" class="jsTooltip">{icon name='pen'}</a>
							<a class="jsDeleteButton jsTooltip pointer" title="{lang}wcf.global.button.delete{/lang}" data-object-id="{@$category->categoryID}" data-confirm-message-html="{lang __encode=true}wcf.acp.timeline.category.delete.sure{/lang}">{icon name='xmark'}</a>

							{event name='rowButtons'}
						</td>
						<td class="columnID">{$category->categoryID}</td>
						<td class="columnTitle"><a href="{link controller='TimelineCategoryEdit' id=$category->categoryID}{/link}" class="category">{$category->categoryName}</a></td>
						<td class="columnText">{if $category->displayMode == 'icon'}{lang}wcf.acp.timeline.displayMode.icon{/lang}{else}{lang}wcf.acp.timeline.displayMode.date{/lang}{/if}</td>
						<td class="columnDigits">{$category->position}</td>

						{event name='columns'}
					</tr>
				{/foreach}
			</tbody>
		</table>
	</div>

	<footer class="contentFooter">
		{hascontent}
			<div class="paginationBottom">
				{content}{@$pagesLinks}{/content}
			</div>
		{/hascontent}

		<nav class="contentFooterNavigation">
			<ul>
				<li><a href="{link controller='TimelineCategoryAdd'}{/link}" class="button">{icon name='plus'} <span>{lang}wcf.acp.timeline.category.add{/lang}</span></a></li>

				{event name='contentFooterNavigation'}
			</ul>
		</nav>
	</footer>
{else}
	<p class="info">{lang}wcf.global.noItems{/lang}</p>
{/if}

{include file='footer'}
