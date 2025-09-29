package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import mx.collections.ArrayCollection;
   import mx.collections.IList;
   import mx.collections.ISort;
   import mx.collections.ISortField;
   import mx.collections.Sort;
   import mx.collections.SortField;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import spark.components.Group;
   import spark.components.List;
   import spark.components.ToggleButton;
   import spark.events.IndexChangeEvent;
   import spark.layouts.HorizontalLayout;
   
   public class EmergencyDataGridComponent extends List
   {
      public static const ITEM_SELECTED:String = "itemSelected";
      
      public static const SELECT_ITEM_EVENT:Event;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         ITEM_SELECTED = "itemSelected";
         if(_loc1_)
         {
            SELECT_ITEM_EVENT = new Event("selectItem",true);
            if(_loc2_ && EmergencyDataGridComponent)
            {
            }
         }
         _skinParts = {
            "nameSortButton":true,
            "listRightButton":true,
            "pagingList":true,
            "dataGroup":false,
            "operationCountSortButton":true,
            "badgeSortButton":true,
            "dropIndicator":false,
            "pagingLabel":false,
            "listLeftButton":true,
            "scroller":false
         };
      }
      
      private var _iteration:uint = 0;
      
      private var _iterationLength:uint = 4;
      
      private var _dataProvider:IList;
      
      private var _sort:ISort;
      
      public var badgeSortButton:ToggleButton;
      
      public var nameSortButton:ToggleButton;
      
      public var operationCountSortButton:ToggleButton;
      
      public var pagingList:List;
      
      public var pagingLabel:LocaLabel;
      
      public var listLeftButton:DynamicImageButton;
      
      public var listRightButton:DynamicImageButton;
      
      public function EmergencyDataGridComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr34);
         }
         this.addEventListener(IndexChangeEvent.CHANGE,this.handleIndexChange);
         if(_loc1_)
         {
            §§goto(addr34);
         }
         addr34:
         this.doubleClickEnabled = true;
         if(!_loc2_)
         {
            this.addEventListener(MouseEvent.DOUBLE_CLICK,this.doubleClickHandler);
         }
      }
      
      private function handleIndexChange(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(selectedIndex != -1)
            {
               if(_loc2_ || _loc3_)
               {
                  dispatchEvent(new Event(ITEM_SELECTED,true));
               }
            }
         }
      }
      
      override public function set dataProvider(param1:IList) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._dataProvider = param1;
            if(_loc2_)
            {
            }
            §§goto(addr53);
         }
         if(this._dataProvider == null)
         {
            if(!_loc3_)
            {
               return;
            }
         }
         else
         {
            this.updatePagingList();
            if(!(_loc3_ && Boolean(this)))
            {
               super.dataProvider = this.currentIteration;
               if(_loc3_)
               {
               }
               §§goto(addr53);
            }
         }
         this.checkScrollButtons();
         addr53:
      }
      
      public function set preselectedIndex(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1 >= 0)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  selectedIndex = param1;
                  if(_loc2_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr46);
         }
         this.handleIndexChange(null);
         addr46:
      }
      
      private function get currentIteration() : IList
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:* = 0;
         var _loc2_:ArrayCollection = null;
         var _loc3_:int = 0;
         var _loc4_:Point = null;
         if(!_loc6_)
         {
            §§push(this._iterationLength);
            if(_loc5_)
            {
               §§push(§§pop() > 0);
               if(_loc5_)
               {
                  §§push(§§pop());
                  if(_loc5_ || Boolean(this))
                  {
                     §§push(§§pop());
                     if(_loc5_ || Boolean(this))
                     {
                        if(§§pop())
                        {
                           if(!(_loc6_ && Boolean(_loc1_)))
                           {
                              §§pop();
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 §§push(this._dataProvider);
                                 if(_loc6_ && Boolean(_loc1_))
                                 {
                                 }
                              }
                              addr85:
                              §§push(Boolean(this._dataProvider.length));
                           }
                        }
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc6_)
                        {
                        }
                     }
                  }
                  §§pop();
                  if(_loc5_)
                  {
                     §§goto(addr85);
                  }
                  addr109:
                  this._iteration = Math.min(this._iteration,_loc1_);
               }
               §§goto(addr316);
            }
            _loc1_ = §§pop();
            if(_loc5_ || Boolean(_loc3_))
            {
               §§goto(addr109);
            }
         }
         _loc2_ = new ArrayCollection();
         if(!(_loc6_ && Boolean(_loc1_)))
         {
            _loc3_ = int(this._iteration * this._iterationLength);
         }
         do
         {
            §§push(_loc3_);
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(§§pop() < this._dataProvider.length);
               if(_loc5_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(!(_loc6_ && Boolean(this)))
                     {
                        §§pop();
                        addr235:
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           §§push(_loc3_);
                        }
                        §§push(this.pagingLabel);
                        §§push(Number(this._iteration + 1).toString() + "/");
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           §§push(§§pop() + _loc1_.toString());
                        }
                        §§pop().text = §§pop();
                        break;
                     }
                  }
               }
               addr216:
               if(§§pop())
               {
                  _loc2_.addItem(this._dataProvider.getItemAt(_loc3_));
                  if(!(_loc5_ || Boolean(this)))
                  {
                     break;
                  }
                  continue;
               }
               if(_loc5_)
               {
                  this.pagingList.selectedIndex = this._iteration;
                  if(!_loc6_)
                  {
                     §§push(this.pagingLabel);
                     if(!_loc6_)
                     {
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                           }
                        }
                        break;
                     }
                     §§goto(addr235);
                  }
               }
               §§goto(addr235);
            }
            §§push(this._iteration + 1);
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               §§push(§§pop() * this._iterationLength);
            }
            §§goto(addr216);
         }
         while(_loc3_++, !(_loc6_ && Boolean(_loc3_)));
         
         _loc4_ = HorizontalLayout(this.pagingList.layout).getScrollPositionDeltaToElement(Math.min(this.pagingList.dataProvider.length,this._iteration + 6));
         if(_loc4_)
         {
            if(_loc5_ || Boolean(_loc1_))
            {
               HorizontalLayout(this.pagingList.layout).horizontalScrollPosition = _loc4_.x;
               if(_loc6_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr314);
         }
         _loc2_.sort = this._sort;
         if(!_loc6_)
         {
            _loc2_.refresh();
            if(_loc5_)
            {
               addr314:
               return _loc2_;
            }
         }
         addr316:
         if(§§pop())
         {
            if(_loc5_)
            {
               §§push(uint(Math.ceil(this._dataProvider.length / this._iterationLength)));
            }
         }
         return null;
      }
      
      private function updatePagingList() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:uint = 0;
         var _loc2_:IList = null;
         var _loc3_:int = 0;
         if(!_loc5_)
         {
            if(this._dataProvider != null)
            {
               if(_loc4_ || Boolean(_loc1_))
               {
               }
               addr51:
               _loc2_ = new ArrayCollection();
               if(!_loc5_)
               {
                  _loc3_ = 1;
               }
               while(true)
               {
                  if(_loc3_ > _loc1_)
                  {
                     if(_loc4_)
                     {
                        this.pagingList.dataProvider = _loc2_;
                     }
                     break;
                  }
                  _loc2_.addItem(_loc3_);
                  if(_loc4_ || Boolean(this))
                  {
                     _loc3_++;
                     if(!_loc4_)
                     {
                        break;
                     }
                  }
               }
            }
            return;
         }
         _loc1_ = Math.ceil(this._dataProvider.length / this._iterationLength);
         §§goto(addr51);
      }
      
      public function get iterationLength() : uint
      {
         return this._iterationLength;
      }
      
      private function checkScrollButtons() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:uint = Math.ceil(this._dataProvider.length / this._iterationLength);
         if(!_loc2_)
         {
            this.listLeftButton.enabled = this._iteration > 0;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr62);
         }
         this.listRightButton.enabled = this._iteration < _loc1_ - 1;
         addr62:
      }
      
      public function set iterationLength(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._iterationLength = param1;
         }
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super.partAdded(param1,param2);
            if(_loc3_ || Boolean(param2))
            {
               if(param2 == this.badgeSortButton)
               {
                  if(!_loc4_)
                  {
                     this.badgeSortButton.addEventListener(MouseEvent.CLICK,this.handleBadgeSortClick);
                     if(!(_loc3_ || Boolean(param2)))
                     {
                        addr81:
                        this.operationCountSortButton.addEventListener(MouseEvent.CLICK,this.handleOperationCountSortClick);
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  else
                  {
                     addr53:
                     this.nameSortButton.addEventListener(MouseEvent.CLICK,this.handleNameSortClick);
                     if(_loc3_)
                     {
                     }
                  }
               }
               else if(param2 == this.nameSortButton)
               {
                  if(_loc3_)
                  {
                     §§goto(addr53);
                  }
               }
               else if(param2 == this.operationCountSortButton)
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr81);
                  }
               }
               else if(param2 == this.pagingList)
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     this.pagingList.addEventListener("rendererClick",this.handleRendererClick);
                     if(!(_loc3_ || Boolean(this)))
                     {
                        addr155:
                        this.listRightButton.addEventListener(MouseEvent.CLICK,this.handleIterateRight);
                     }
                  }
               }
               else if(param2 == this.listLeftButton)
               {
                  if(_loc4_ && Boolean(param1))
                  {
                     §§goto(addr155);
                  }
               }
               else if(param2 == this.listRightButton)
               {
                  if(_loc3_)
                  {
                     §§goto(addr155);
                  }
               }
               §§goto(addr162);
            }
            this.listLeftButton.addEventListener(MouseEvent.CLICK,this.handleIterateLeft);
            if(_loc4_ && _loc3_)
            {
            }
            §§goto(addr162);
         }
         addr162:
      }
      
      private function handleBadgeSortClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.sortField(this.badgeSortButton.selected,this.nameSortButton.selected,this.operationCountSortButton.selected,1);
            if(!(_loc2_ && _loc2_))
            {
               this._iteration = 0;
               if(_loc3_)
               {
                  this.dataProvider = this._dataProvider;
               }
            }
         }
      }
      
      private function handleNameSortClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.sortField(this.badgeSortButton.selected,this.nameSortButton.selected,this.operationCountSortButton.selected,2);
            if(!(_loc2_ && Boolean(param1)))
            {
               this._iteration = 0;
               if(_loc3_)
               {
               }
               §§goto(addr51);
            }
         }
         this.dataProvider = this._dataProvider;
         addr51:
      }
      
      private function handleOperationCountSortClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.sortField(this.badgeSortButton.selected,this.nameSortButton.selected,this.operationCountSortButton.selected,3);
            if(_loc2_)
            {
               this._iteration = 0;
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr50);
         }
         this.dataProvider = this._dataProvider;
         addr50:
      }
      
      private function handleRendererClick(param1:Event) : void
      {
      }
      
      private function sortField(param1:Boolean, param2:Boolean, param3:Boolean, param4:uint = 4) : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         if(!_loc9_)
         {
            if(!(this._dataProvider is ArrayCollection))
            {
               if(!_loc9_)
               {
                  return;
               }
            }
         }
         this._sort = new Sort();
         var _loc5_:ISortField = new SortField("specialisationGfxId",true,!param1,false);
         var _loc6_:ISortField = new SortField("name",true,!param2,false);
         var _loc7_:ISortField = new SortField("operationsLeft",true,!param3,true);
         var _loc8_:* = param4;
         if(_loc10_ || param3)
         {
            §§push(1);
            if(!_loc9_)
            {
               §§push(_loc8_);
               if(!(_loc9_ && Boolean(this)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc10_ || param1)
                     {
                        §§push(0);
                        if(!(_loc10_ || param3))
                        {
                           addr187:
                        }
                     }
                     else
                     {
                        addr179:
                        §§push(1);
                        if(!(_loc9_ && param2))
                        {
                           §§goto(addr187);
                        }
                     }
                  }
                  else
                  {
                     §§push(2);
                     if(_loc10_ || Boolean(this))
                     {
                        §§push(_loc8_);
                        if(_loc10_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc9_ && param1))
                              {
                                 §§goto(addr179);
                              }
                           }
                           else
                           {
                              §§push(3);
                              if(_loc9_ && param3)
                              {
                              }
                           }
                        }
                     }
                     addr201:
                  }
                  §§goto(addr213);
               }
               §§goto(addr197);
            }
            addr197:
            if(§§pop() !== §§pop())
            {
               §§push(3);
            }
            addr213:
            switch(§§pop())
            {
               case 0:
                  this._sort.fields = [_loc5_];
                  if(_loc9_ && param3)
                  {
                     addr90:
                  }
                  addr222:
                  ArrayCollection(this._dataProvider).sort = this._sort;
                  if(!_loc9_)
                  {
                     addr231:
                     ArrayCollection(this._dataProvider).refresh();
                  }
                  break;
               case 1:
                  this._sort.fields = [_loc6_];
                  if(!(_loc9_ && param3))
                  {
                     §§goto(addr90);
                  }
                  §§goto(addr231);
               case 2:
                  this._sort.fields = [_loc7_];
                  if(_loc10_ || param1)
                  {
                  }
                  §§goto(addr222);
               default:
                  this._sort.fields = [_loc5_,_loc6_,_loc7_];
                  if(!_loc9_)
                  {
                     §§goto(addr222);
                  }
            }
            return;
            §§push(_loc8_);
         }
         §§push(2);
         if(_loc10_)
         {
            §§goto(addr201);
         }
         §§goto(addr213);
      }
      
      private function handleIterateLeft(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            var _loc2_:* = this;
            var _loc3_:* = _loc2_._iteration - 1;
            if(!_loc4_)
            {
               _loc2_._iteration = _loc3_;
            }
            if(_loc5_)
            {
               this.updatePagingList();
               if(_loc5_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr62);
         }
         super.dataProvider = this.currentIteration;
         if(!_loc4_)
         {
            this.checkScrollButtons();
         }
         addr62:
      }
      
      private function handleIterateRight(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || _loc3_)
         {
            var _loc2_:* = this;
            var _loc3_:* = _loc2_._iteration + 1;
            if(!_loc5_)
            {
               _loc2_._iteration = _loc3_;
            }
            if(_loc4_)
            {
               this.updatePagingList();
               if(_loc4_ || Boolean(_loc2_))
               {
                  super.dataProvider = this.currentIteration;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr71);
         }
         this.checkScrollButtons();
         addr71:
      }
      
      private function doubleClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§goto(addr62);
         }
         §§push(param1.target is DynamicImageButton);
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr61);
         }
         addr62:
         §§push(param1.target is Group);
         if(!_loc3_)
         {
            §§push(!§§pop());
            if(_loc2_ || _loc3_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§pop();
                     if(_loc2_)
                     {
                     }
                     §§goto(addr75);
                  }
                  addr61:
                  §§push(!§§pop());
               }
            }
         }
         if(§§pop())
         {
            if(_loc2_)
            {
               this.handleIndexChange(null);
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§goto(addr75);
               }
            }
         }
         addr75:
         dispatchEvent(SELECT_ITEM_EVENT);
      }
   }
}

