package net.bigpoint.cityrama.view.friendBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.friends.vo.CenterItemFriendDataVo;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class FriendDetailsCenterComponent extends Group
   {
      private var _1161660680centerItem:LargeDetailFriendComponent;
      
      private var _66047092scrollLeft:DynamicImageButton;
      
      private var _2053120847scrollRight:DynamicImageButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CenterItemFriendDataVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function FriendDetailsCenterComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr61);
         }
         mx_internal::_document = this;
         if(!_loc2_)
         {
            this.width = 270;
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr61);
         }
         this.mxmlContent = [this._FriendDetailsCenterComponent_HGroup1_c(),this._FriendDetailsCenterComponent_VGroup1_c(),this._FriendDetailsCenterComponent_VGroup2_c()];
         addr61:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:CenterItemFriendDataVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr98);
         }
         this._dataIsDirty = true;
         if(!_loc3_)
         {
            §§goto(addr96);
         }
         addr98:
         if(RandomUtilities.isUnEqual(param1,this._data))
         {
            if(_loc2_ || _loc2_)
            {
               §§push(this.centerItem);
               if(_loc2_ || Boolean(param1))
               {
                  §§pop().showBuyButton = param1.showButton;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(this.centerItem);
                     if(_loc2_ || _loc3_)
                     {
                        §§pop().buttonInfos = param1;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr96:
                  invalidateProperties();
               }
               addr81:
               §§pop().data = param1.friendVO;
               if(!_loc3_)
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr81);
            §§push(this.centerItem);
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.commitProperties();
            if(!_loc2_)
            {
               if(this._data)
               {
                  if(!_loc2_)
                  {
                     this.centerItem.showBuyButton = this._data.showButton;
                     if(_loc1_)
                     {
                        if(this._dataIsDirty)
                        {
                           if(_loc2_ && _loc1_)
                           {
                           }
                        }
                     }
                  }
                  this._dataIsDirty = false;
                  if(_loc1_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.setToolTip();
         addr68:
      }
      
      private function handleRight() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            dispatchEvent(new Event("right",true));
         }
      }
      
      private function handleLeft() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            dispatchEvent(new Event("left",true));
         }
      }
      
      private function setToolTip() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.scrollLeft.toolTip = LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.pending.previous");
            if(!_loc1_)
            {
               this.scrollRight.toolTip = LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.pending.next");
            }
         }
      }
      
      private function _FriendDetailsCenterComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  addr74:
                  _loc1_.mxmlContent = [this._FriendDetailsCenterComponent_LargeDetailFriendComponent1_i()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr89);
               }
               §§goto(addr86);
            }
            _loc1_.percentHeight = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr74);
            }
            §§goto(addr86);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr86:
               _loc1_.document = this;
               addr89:
               return _loc1_;
            }
         }
         §§goto(addr74);
      }
      
      private function _FriendDetailsCenterComponent_LargeDetailFriendComponent1_i() : LargeDetailFriendComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LargeDetailFriendComponent = new LargeDetailFriendComponent();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "centerItem";
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               addr68:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr73);
            }
            §§goto(addr83);
         }
         addr73:
         this.centerItem = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            addr83:
            BindingManager.executeBindings(this,"centerItem",this.centerItem);
         }
         return _loc1_;
      }
      
      private function _FriendDetailsCenterComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr91);
               }
               _loc1_.width = 41;
               if(_loc3_ || _loc2_)
               {
               }
               addr88:
               _loc1_.document = this;
               §§goto(addr91);
            }
         }
         _loc1_.left = -2;
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._FriendDetailsCenterComponent_DynamicImageButton1_i(),this._FriendDetailsCenterComponent_Group2_c()];
            if(_loc2_)
            {
            }
            §§goto(addr91);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr88);
            }
         }
         addr91:
         return _loc1_;
      }
      
      private function _FriendDetailsCenterComponent_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "listLeft";
            if(_loc3_)
            {
               _loc1_.addEventListener("click",this.__scrollLeft_click);
               if(!_loc2_)
               {
                  _loc1_.id = "scrollLeft";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr61);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr61);
            }
            addr61:
            _loc1_.document = this;
            if(_loc3_)
            {
               addr66:
               this.scrollLeft = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"scrollLeft",this.scrollLeft);
               }
            }
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      public function __scrollLeft_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleLeft();
         }
      }
      
      private function _FriendDetailsCenterComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.height = 40;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendDetailsCenterComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.right = -1.5;
               if(!_loc3_)
               {
                  _loc1_.width = 41;
                  if(_loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr87:
                     _loc1_.document = this;
                     §§goto(addr90);
                  }
               }
            }
            addr68:
            _loc1_.mxmlContent = [this._FriendDetailsCenterComponent_DynamicImageButton2_i(),this._FriendDetailsCenterComponent_Group3_c()];
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr82);
            }
            §§goto(addr87);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_)
         {
            §§goto(addr68);
         }
         addr82:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
            }
         }
         addr90:
         return _loc1_;
      }
      
      private function _FriendDetailsCenterComponent_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "listRight";
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr86);
         }
         _loc1_.addEventListener("click",this.__scrollRight_click);
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.id = "scrollRight";
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.scrollRight = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr86);
         }
         BindingManager.executeBindings(this,"scrollRight",this.scrollRight);
         addr86:
         return _loc1_;
      }
      
      public function __scrollRight_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.handleRight();
         }
      }
      
      private function _FriendDetailsCenterComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 40;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr40);
            }
         }
         _loc1_.document = this;
         addr40:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get centerItem() : LargeDetailFriendComponent
      {
         return this._1161660680centerItem;
      }
      
      public function set centerItem(param1:LargeDetailFriendComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1161660680centerItem;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1161660680centerItem = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"centerItem",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollLeft() : DynamicImageButton
      {
         return this._66047092scrollLeft;
      }
      
      public function set scrollLeft(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._66047092scrollLeft;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this._66047092scrollLeft = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeft",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRight() : DynamicImageButton
      {
         return this._2053120847scrollRight;
      }
      
      public function set scrollRight(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2053120847scrollRight;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._2053120847scrollRight = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRight",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

