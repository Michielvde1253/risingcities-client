package net.bigpoint.cityrama.view.friendBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendLevelStarComponent;
   import net.bigpoint.cityrama.view.friendBook.ui.components.GridItemFriendBookComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class GridItemFriendBookNormalSkin extends SparkSkin implements IStateClient2
   {
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _292147534costGroup:Group;
      
      private var _2096547611friendLevelStarComponent:FriendLevelStarComponent;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var _1844873785newIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:GridItemFriendBookComponent;
      
      public function GridItemFriendBookNormalSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.width = 132;
                  if(_loc2_)
                  {
                     this.height = 160;
                     if(_loc1_)
                     {
                     }
                     addr68:
                     this.addEventListener("creationComplete",this.___GridItemFriendBookNormalSkin_SparkSkin1_creationComplete);
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     §§goto(addr125);
                  }
                  states = [new State({
                     "name":"up",
                     "overrides":[]
                  }),new State({
                     "name":"normal",
                     "overrides":[]
                  }),new State({
                     "name":"over",
                     "overrides":[]
                  }),new State({
                     "name":"down",
                     "overrides":[]
                  }),new State({
                     "name":"disabled",
                     "overrides":[]
                  })];
                  addr125:
                  return;
               }
            }
            addr63:
            this.currentState = "up";
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         this.mxmlContent = [this._GridItemFriendBookNormalSkin_HGroup1_c()];
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr63);
         }
         §§goto(addr68);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
                  {
                     return;
                  }
               }
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
      }
      
      override protected function measure() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.measure();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.commitProperties();
         }
      }
      
      private function _GridItemFriendBookNormalSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.gap = 0;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr76);
         }
         _loc1_.mxmlContent = [this._GridItemFriendBookNormalSkin_Group1_c(),this._GridItemFriendBookNormalSkin_VGroup1_c()];
         if(_loc3_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 8;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr61);
            }
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._GridItemFriendBookNormalSkin_Group2_c(),this._GridItemFriendBookNormalSkin_Group3_c()];
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.height = 20;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr62);
            }
            §§goto(addr59);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr59:
               _loc1_.document = this;
               §§goto(addr62);
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            _loc1_.mxmlContent = [this._GridItemFriendBookNormalSkin_Group4_i(),this._GridItemFriendBookNormalSkin_BriskImageDynaLib1_i(),this._GridItemFriendBookNormalSkin_BriskImageDynaLib2_i(),this._GridItemFriendBookNormalSkin_BriskImageDynaLib3_i(),this._GridItemFriendBookNormalSkin_BriskMCDynaLib2_c(),this._GridItemFriendBookNormalSkin_FriendLevelStarComponent1_i(),this._GridItemFriendBookNormalSkin_BriskImageDynaLib4_i()];
            §§goto(addr51);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr51);
         }
         addr51:
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr90);
         }
         _loc1_.document = this;
         addr90:
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_Group4_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.bottom = -20;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._GridItemFriendBookNormalSkin_BriskMCDynaLib1_c(),this._GridItemFriendBookNormalSkin_VGroup2_c()];
                  if(_loc3_)
                  {
                     _loc1_.id = "costGroup";
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr73);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr73);
         }
         BindingManager.executeBindings(this,"costGroup",this.costGroup);
         addr73:
         this.costGroup = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaMCSourceName = "stickyPaperCenterDetail";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.bottom = 12;
                     if(_loc3_)
                     {
                        _loc1_.width = 104;
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     addr94:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
            _loc1_.height = 38;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr94);
            }
         }
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 116;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.paddingTop = 4;
               if(_loc3_ || _loc2_)
               {
               }
               addr84:
               _loc1_.mxmlContent = [this._GridItemFriendBookNormalSkin_LocaLabel1_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr104);
            }
            _loc1_.height = 36;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  addr104:
                  return _loc1_;
               }
               §§goto(addr84);
            }
            addr101:
            _loc1_.document = this;
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr101);
            }
         }
         §§goto(addr84);
      }
      
      private function _GridItemFriendBookNormalSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "friendNameLabel";
            if(_loc3_)
            {
               _loc1_.maxWidth = 92;
               if(_loc3_)
               {
                  _loc1_.maxHeight = 28;
                  if(!_loc2_)
                  {
                     _loc1_.bottom = -10;
                     if(_loc3_)
                     {
                     }
                     addr84:
                     _loc1_.document = this;
                     if(!(_loc2_ && _loc3_))
                     {
                        addr94:
                        this.itemLabel = _loc1_;
                        if(_loc3_)
                        {
                           addr99:
                           BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
                        }
                     }
                  }
               }
               return _loc1_;
            }
            addr67:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr84);
               }
            }
            §§goto(addr94);
         }
         _loc1_.text = "peter Mann Grafenstein";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "itemLabel";
            if(!_loc2_)
            {
               §§goto(addr67);
            }
            §§goto(addr99);
         }
         §§goto(addr94);
      }
      
      private function _GridItemFriendBookNormalSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.top = 6;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr79:
                  BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
               }
               _loc1_.id = "backgroundPrint";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
            this.backgroundPrint = _loc1_;
            if(_loc3_)
            {
               §§goto(addr79);
            }
         }
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalCenter = -12;
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.dynaBmpSourceName = "polaroid_friend";
                     if(!_loc2_)
                     {
                        _loc1_.id = "image";
                        if(!(_loc2_ && _loc3_))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_ && Boolean(_loc1_))
                              {
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr99);
               }
            }
            _loc1_.document = this;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr99);
            }
         }
         BindingManager.executeBindings(this,"image",this.image);
         addr99:
         this.image = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.bottom = 43;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.right = 15;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr103);
               }
               _loc1_.dynaBmpSourceName = "architect_icon_detailinfo";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "infoIcon";
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr103);
            }
            addr98:
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr103);
            }
            §§goto(addr113);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr98);
            }
            §§goto(addr113);
         }
         addr103:
         this.infoIcon = _loc1_;
         if(_loc2_ || _loc2_)
         {
            addr113:
            BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
         }
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.top = -3;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            _loc1_.dynaMCSourceName = "stickytape_top";
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr68);
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_FriendLevelStarComponent1_i() : FriendLevelStarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:FriendLevelStarComponent = new FriendLevelStarComponent();
         if(!_loc3_)
         {
            _loc1_.id = "friendLevelStarComponent";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr74);
               }
               addr58:
               this.friendLevelStarComponent = _loc1_;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr68);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr58);
         }
         addr68:
         BindingManager.executeBindings(this,"friendLevelStarComponent",this.friendLevelStarComponent);
         addr74:
         return _loc1_;
      }
      
      private function _GridItemFriendBookNormalSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.top = -8;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.right = 0;
                  if(!_loc2_)
                  {
                     _loc1_.measuredWidth = 0;
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.includeInLayout = false;
                        if(!_loc2_)
                        {
                           _loc1_.visible = true;
                           if(_loc2_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr82);
               }
               _loc1_.dynaBmpSourceName = "new_icon";
               if(!_loc2_)
               {
                  §§goto(addr82);
               }
               §§goto(addr114);
            }
            §§goto(addr104);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr104:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr109:
                  this.newIcon = _loc1_;
                  if(_loc3_)
                  {
                     addr114:
                     BindingManager.executeBindings(this,"newIcon",this.newIcon);
                     §§goto(addr82);
                  }
               }
               §§goto(addr82);
            }
            addr82:
            _loc1_.id = "newIcon";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            return _loc1_;
         }
         §§goto(addr109);
      }
      
      public function ___GridItemFriendBookNormalSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get backgroundPrint() : BriskImageDynaLib
      {
         return this._1299216927backgroundPrint;
      }
      
      public function set backgroundPrint(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1299216927backgroundPrint;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1299216927backgroundPrint = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get costGroup() : Group
      {
         return this._292147534costGroup;
      }
      
      public function set costGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._292147534costGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._292147534costGroup = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costGroup",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get friendLevelStarComponent() : FriendLevelStarComponent
      {
         return this._2096547611friendLevelStarComponent;
      }
      
      public function set friendLevelStarComponent(param1:FriendLevelStarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2096547611friendLevelStarComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr77);
         }
         this._2096547611friendLevelStarComponent = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"friendLevelStarComponent",_loc2_,param1));
               }
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get image() : BriskImageDynaLib
      {
         return this._100313435image;
      }
      
      public function set image(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._100313435image;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._100313435image = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get infoIcon() : BriskImageDynaLib
      {
         return this._177606215infoIcon;
      }
      
      public function set infoIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._177606215infoIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._177606215infoIcon = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemLabel() : LocaLabel
      {
         return this._2135689121itemLabel;
      }
      
      public function set itemLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2135689121itemLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2135689121itemLabel = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get newIcon() : BriskImageDynaLib
      {
         return this._1844873785newIcon;
      }
      
      public function set newIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1844873785newIcon;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1844873785newIcon = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newIcon",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : GridItemFriendBookComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:GridItemFriendBookComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

