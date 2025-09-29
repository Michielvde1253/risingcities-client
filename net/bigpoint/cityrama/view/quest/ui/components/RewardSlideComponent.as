package net.bigpoint.cityrama.view.quest.ui.components
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.ExternalScrollableList;
   import net.bigpoint.cityrama.view.common.components.RewardItemRenderer;
   import net.bigpoint.cityrama.view.quest.ui.skin.BubblePagingListSkin;
   import net.bigpoint.cityrama.view.quest.ui.skin.RewardSlideListSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.events.IndexChangeEvent;
   
   public class RewardSlideComponent extends Group
   {
      private static const SLIDE_DURATION:int = 2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || RewardSlideComponent)
      {
         SLIDE_DURATION = 2;
      }
      
      private var _1302042186pagingList:List;
      
      private var _1690977389rewardList:ExternalScrollableList;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _showPaging:Boolean = true;
      
      private var _data:ArrayCollection;
      
      private var _isDirty:Boolean;
      
      public function RewardSlideComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
            }
            §§goto(addr90);
         }
         this.minWidth = 115;
         if(!(_loc1_ && Boolean(this)))
         {
            this.width = 115;
            if(_loc2_ || _loc2_)
            {
               this.maxWidth = 115;
               if(!(_loc1_ && Boolean(this)))
               {
                  this.percentHeight = 100;
                  if(_loc1_)
                  {
                  }
               }
               this.mxmlContent = [this._RewardSlideComponent_VGroup1_c()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr90);
         }
         this.addEventListener("removedFromStage",this.___RewardSlideComponent_Group1_removedFromStage);
         addr90:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr44);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_ || Boolean(this))
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr44:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.commitProperties();
            if(_loc1_)
            {
               §§push(Boolean(this._data));
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                        §§pop();
                        if(_loc1_ || _loc2_)
                        {
                           §§push(this._isDirty);
                           if(_loc1_)
                           {
                           }
                        }
                        addr92:
                        TweenMax.delayedCall(SLIDE_DURATION,this.changeSlide);
                     }
                  }
                  addr53:
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                        this._isDirty = false;
                        if(_loc1_ || _loc1_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr53);
               §§push(§§pop());
            }
            this.pagingList.dataProvider = this._data;
            if(_loc1_ || _loc2_)
            {
               this.rewardList.dataProvider = this._data;
               if(_loc1_)
               {
                  §§goto(addr92);
               }
            }
         }
      }
      
      private function handlePagingChanged(param1:IndexChangeEvent = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            TweenMax.killDelayedCallsTo(this.changeSlide);
            if(_loc2_ || _loc3_)
            {
               this.rewardList.scrollToPage(this.pagingList.selectedIndex);
               if(_loc3_)
               {
               }
            }
            §§goto(addr46);
         }
         TweenMax.delayedCall(SLIDE_DURATION,this.changeSlide);
         addr46:
      }
      
      private function changeSlide() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            if(this.pagingList.selectedIndex < this._data.length - 1)
            {
               if(_loc3_)
               {
                  var _loc1_:* = this.pagingList;
                  var _loc2_:* = _loc1_.selectedIndex + 1;
                  if(!_loc4_)
                  {
                     _loc1_.selectedIndex = _loc2_;
                  }
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            else
            {
               this.pagingList.selectedIndex = 0;
               if(_loc3_)
               {
               }
            }
            §§goto(addr69);
         }
         this.handlePagingChanged();
         addr69:
      }
      
      public function set data(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(RandomUtilities.isUnEqual(param1,this._data))
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._data = param1;
                  if(_loc2_)
                  {
                  }
               }
               this._isDirty = true;
               if(_loc3_)
               {
               }
            }
            §§goto(addr47);
         }
         invalidateProperties();
         addr47:
      }
      
      private function handleRemoved() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            TweenMax.killDelayedCallsTo(this.changeSlide);
         }
      }
      
      public function set showPaging(param1:Boolean) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || param1)
         {
            this._showPaging = param1;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr49);
         }
         this.pagingList.includeInLayout = this.pagingList.visible = this._showPaging;
         addr49:
      }
      
      private function handleOver() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            TweenMax.killDelayedCallsTo(this.changeSlide);
         }
      }
      
      private function handleOut() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            TweenMax.delayedCall(SLIDE_DURATION,this.changeSlide);
         }
      }
      
      private function _RewardSlideComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "top";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr87:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr100);
               }
            }
            §§goto(addr97);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_)
         {
            _loc1_.gap = -8;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._RewardSlideComponent_ExternalScrollableList1_i(),this._RewardSlideComponent_List1_i()];
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr87);
         }
         addr97:
         _loc1_.document = this;
         addr100:
         return _loc1_;
      }
      
      private function _RewardSlideComponent_ExternalScrollableList1_i() : ExternalScrollableList
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ExternalScrollableList = new ExternalScrollableList();
         if(!_loc3_)
         {
            _loc1_.itemRenderer = this._RewardSlideComponent_ClassFactory1_c();
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr82:
               _loc1_.id = "rewardList";
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr104:
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                        addr119:
                        BindingManager.executeBindings(this,"rewardList",this.rewardList);
                     }
                  }
               }
               this.rewardList = _loc1_;
               if(!_loc3_)
               {
                  §§goto(addr119);
               }
            }
            _loc1_.setStyle("skinClass",RewardSlideListSkin);
            if(_loc2_ || _loc2_)
            {
               _loc1_.addEventListener("rollOver",this.__rewardList_rollOver);
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.addEventListener("rollOut",this.__rewardList_rollOut);
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr104);
            }
            §§goto(addr82);
         }
         return _loc1_;
      }
      
      private function _RewardSlideComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc2_)
         {
            _loc1_.generator = RewardItemRenderer;
         }
         return _loc1_;
      }
      
      public function __rewardList_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleOver();
         }
      }
      
      public function __rewardList_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.handleOut();
         }
      }
      
      private function _RewardSlideComponent_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_)
         {
            _loc1_.itemRenderer = this._RewardSlideComponent_ClassFactory2_c();
            if(!_loc3_)
            {
               _loc1_.selectedIndex = 0;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  addr70:
                  _loc1_.id = "pagingList";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                     addr102:
                     this.pagingList = _loc1_;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr113);
                  }
               }
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.setStyle("skinClass",BubblePagingListSkin);
                  if(_loc2_)
                  {
                     _loc1_.addEventListener("change",this.__pagingList_change);
                     if(!_loc3_)
                     {
                        §§goto(addr70);
                     }
                  }
               }
            }
            §§goto(addr107);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr102);
         }
         addr107:
         BindingManager.executeBindings(this,"pagingList",this.pagingList);
         addr113:
         return _loc1_;
      }
      
      private function _RewardSlideComponent_ClassFactory2_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc2_)
         {
            _loc1_.generator = BubblePagingItemRenderer;
         }
         return _loc1_;
      }
      
      public function __pagingList_change(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.handlePagingChanged(param1);
         }
      }
      
      public function ___RewardSlideComponent_Group1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleRemoved();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get pagingList() : List
      {
         return this._1302042186pagingList;
      }
      
      public function set pagingList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1302042186pagingList;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pagingList",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1302042186pagingList = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardList() : ExternalScrollableList
      {
         return this._1690977389rewardList;
      }
      
      public function set rewardList(param1:ExternalScrollableList) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1690977389rewardList;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1690977389rewardList = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardList",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

