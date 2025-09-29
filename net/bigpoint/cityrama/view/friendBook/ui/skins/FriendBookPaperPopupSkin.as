package net.bigpoint.cityrama.view.friendBook.ui.skins
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.friendBook.ui.components.FriendBookPaperPopupWindow;
   import spark.components.Button;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FriendBookPaperPopupSkin extends SparkSkin implements IStateClient2
   {
      private var _1022398728actionButton:Button;
      
      private var _1629589545actionButton1:Button;
      
      private var _1629589546actionButton2:Button;
      
      private var _1906413305backButton:DynamicImageButton;
      
      private var _312699062closeButton:DynamicImageButton;
      
      private var _809612678contentGroup:Group;
      
      private var _104976386moveArea:Group;
      
      private var _216916822sideMenu:Group;
      
      private var _881418178tabBar:BriskImageDynaLib;
      
      private var _1133061742tabOneGroup:HGroup;
      
      private var _1210330454tabOneIcon:BriskImageDynaLib;
      
      private var _1137159907tabOneLabel:LocaLabel;
      
      private var _2077196541tabThreGroup:HGroup;
      
      private var _625775477tabThreIcon:BriskImageDynaLib;
      
      private var _2073098376tabThreLabel:LocaLabel;
      
      private var _941068872tabTwoGroup:HGroup;
      
      private var _800881776tabTwoIcon:BriskImageDynaLib;
      
      private var _945167037tabTwoLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _menueTab:int = 1;
      
      private var _dirty:Boolean;
      
      private var _213507019hostComponent:FriendBookPaperPopupWindow;
      
      public function FriendBookPaperPopupSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_ || Boolean(this))
               {
                  this.width = 785;
                  if(!_loc1_)
                  {
                     this.height = 430;
                     if(_loc2_)
                     {
                        this.mxmlContent = [this._FriendBookPaperPopupSkin_Group1_i(),this._FriendBookPaperPopupSkin_Group2_c()];
                        if(!_loc1_)
                        {
                           this.currentState = "normal";
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                     }
                  }
                  this.addEventListener("creationComplete",this.___FriendBookPaperPopupSkin_SparkSkin1_creationComplete);
                  if(_loc1_)
                  {
                  }
               }
            }
            §§goto(addr129);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         }),new State({
            "name":"inactive",
            "overrides":[]
         }),new State({
            "name":"disabledWithControlBar",
            "overrides":[]
         }),new State({
            "name":"normalWithControlBar",
            "overrides":[]
         }),new State({
            "name":"inactiveWithControlBar",
            "overrides":[]
         })];
         addr129:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function init() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:uint = 16754688;
         if(!_loc2_)
         {
            if(getStyle("titleColor"))
            {
               if(!_loc2_)
               {
                  _loc1_ = uint(getStyle("titleColor"));
                  if(_loc2_ && _loc3_)
                  {
                  }
                  this.tabTwoLabel.text = ResourceManager.getInstance().getString(String("rcl.booklayer.friendbook"),String("rcl.booklayer.friendbook.inviteTab"));
                  addr63:
                  if(_loc2_)
                  {
                  }
               }
               this.tabThreLabel.text = ResourceManager.getInstance().getString(String("rcl.booklayer.friendbook"),String("rcl.booklayer.friendbook.friendMessageTab"));
            }
            this.tabOneLabel.text = ResourceManager.getInstance().getString(String("rcl.booklayer.friendbook"),String("rcl.booklayer.friendbook.inviteFriendsTab"));
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr63);
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.commitProperties();
            if(!_loc2_)
            {
               if(this._dirty)
               {
                  if(!_loc2_)
                  {
                     §§push(this._menueTab);
                     if(_loc1_ || Boolean(this))
                     {
                        addr80:
                        §§push(1);
                        if(_loc1_)
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc1_)
                              {
                                 §§push(this.tabBar);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§push("layerbase_top_tab_friends");
                                    if(_loc1_ || Boolean(this))
                                    {
                                       §§pop().dynaBmpSourceName = §§pop();
                                       if(_loc2_ && _loc2_)
                                       {
                                       }
                                    }
                                    addr114:
                                    §§pop().dynaBmpSourceName = §§pop();
                                 }
                                 addr99:
                                 §§push("layerbase_top_tab_addfriends");
                                 if(!_loc2_)
                                 {
                                    §§pop().dynaBmpSourceName = §§pop();
                                    if(_loc2_ && _loc1_)
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr114);
                                 }
                              }
                              addr110:
                           }
                           else
                           {
                              §§push(this._menueTab);
                           }
                           addr113:
                           §§goto(addr114);
                           §§push("layerbase_top_tab_messages");
                        }
                        if(§§pop() == §§pop())
                        {
                           if(_loc1_)
                           {
                           }
                           §§goto(addr110);
                        }
                        else
                        {
                           §§push(this.tabBar);
                        }
                        §§goto(addr113);
                     }
                     §§goto(addr80);
                     §§push(2);
                  }
               }
            }
            §§push(this.tabBar);
            if(!(_loc2_ && _loc1_))
            {
               §§goto(addr99);
            }
            else
            {
               §§goto(addr113);
            }
         }
      }
      
      public function resetToFriend_TAB() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._menueTab = 1;
            if(_loc1_)
            {
            }
            §§goto(addr38);
         }
         this._dirty = true;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr38);
         }
         addr38:
         invalidateProperties();
      }
      
      public function clickAction1(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._menueTab = 1;
            if(_loc2_ || _loc2_)
            {
               this._dirty = true;
               if(_loc2_)
               {
                  invalidateProperties();
               }
            }
         }
      }
      
      public function clickAction2(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            dispatchEvent(new Event("callMessaging",true,true));
         }
      }
      
      public function clickAction(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._menueTab = 2;
            if(_loc2_)
            {
            }
            §§goto(addr26);
         }
         this._dirty = true;
         if(!_loc2_)
         {
            §§goto(addr26);
         }
         addr26:
         invalidateProperties();
      }
      
      private function _FriendBookPaperPopupSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.left = 765;
            if(!_loc3_)
            {
               _loc1_.width = 80;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.top = 30;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.bottom = 18;
                     if(_loc2_ || _loc3_)
                     {
                        _loc1_.id = "sideMenu";
                        if(_loc3_)
                        {
                        }
                        §§goto(addr109);
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr109);
                  }
               }
               this.sideMenu = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr109);
            }
         }
         BindingManager.executeBindings(this,"sideMenu",this.sideMenu);
         addr109:
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._FriendBookPaperPopupSkin_Group3_c(),this._FriendBookPaperPopupSkin_Group6_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr65);
         }
         _loc1_.document = this;
         addr65:
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 785;
            if(_loc3_)
            {
               _loc1_.height = 437;
               if(_loc3_ || _loc3_)
               {
               }
               _loc1_.mxmlContent = [this._FriendBookPaperPopupSkin_VGroup1_c(),this._FriendBookPaperPopupSkin_Group5_i(),this._FriendBookPaperPopupSkin_DynamicImageButton1_i(),this._FriendBookPaperPopupSkin_DynamicImageButton2_i(),this._FriendBookPaperPopupSkin_Button1_i(),this._FriendBookPaperPopupSkin_Button2_i(),this._FriendBookPaperPopupSkin_Button3_i()];
               addr52:
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr83);
               }
            }
            _loc1_.bottom = 0;
            if(_loc3_ || _loc2_)
            {
               §§goto(addr52);
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         addr83:
         if(!_loc1_.document)
         {
            if(_loc2_ && _loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._FriendBookPaperPopupSkin_Group4_c(),this._FriendBookPaperPopupSkin_BriskImageDynaLib5_c()];
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr68);
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._FriendBookPaperPopupSkin_BriskImageDynaLib1_i(),this._FriendBookPaperPopupSkin_HGroup1_c()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr44);
         }
         _loc1_.document = this;
         addr44:
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layerbase_top_tab_friends";
               if(_loc3_)
               {
               }
            }
            addr88:
            this.tabBar = _loc1_;
            if(_loc2_ || _loc3_)
            {
               BindingManager.executeBindings(this,"tabBar",this.tabBar);
            }
            §§goto(addr104);
         }
         _loc1_.width = 785;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.height = 41;
            if(_loc3_)
            {
            }
            addr61:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               addr104:
               return _loc1_;
            }
            §§goto(addr88);
         }
         _loc1_.id = "tabBar";
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr61);
         }
         §§goto(addr88);
      }
      
      private function _FriendBookPaperPopupSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.paddingLeft = 20;
            if(_loc3_ || _loc3_)
            {
            }
            addr65:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr78);
         }
         _loc1_.paddingTop = 2;
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._FriendBookPaperPopupSkin_HGroup2_i(),this._FriendBookPaperPopupSkin_HGroup3_i(),this._FriendBookPaperPopupSkin_HGroup4_i()];
            if(_loc2_)
            {
            }
            addr78:
            return _loc1_;
         }
         §§goto(addr65);
      }
      
      private function _FriendBookPaperPopupSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.paddingLeft = 10;
            if(!_loc2_)
            {
               _loc1_.paddingTop = 4;
               if(_loc3_ || _loc3_)
               {
               }
               addr52:
               _loc1_.horizontalAlign = "left";
               if(_loc3_)
               {
                  addr57:
                  _loc1_.mxmlContent = [this._FriendBookPaperPopupSkin_BriskImageDynaLib2_i(),this._FriendBookPaperPopupSkin_LocaLabel1_i()];
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               _loc1_.id = "tabOneGroup";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr109);
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr109);
            }
            this.tabOneGroup = _loc1_;
            if(!_loc2_)
            {
               BindingManager.executeBindings(this,"tabOneGroup",this.tabOneGroup);
            }
            addr109:
            return _loc1_;
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr52);
         }
         §§goto(addr57);
      }
      
      private function _FriendBookPaperPopupSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "tabicon_friendsglobal";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "tabOneIcon";
                  if(_loc3_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                        addr84:
                        BindingManager.executeBindings(this,"tabOneIcon",this.tabOneIcon);
                     }
                     addr79:
                     this.tabOneIcon = _loc1_;
                     if(_loc3_)
                     {
                        §§goto(addr84);
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr79);
                  }
                  §§goto(addr84);
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.text = "FREUNDE";
            if(_loc3_)
            {
               _loc1_.width = 150;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr90);
            }
            _loc1_.maxHeight = 13;
            if(_loc3_)
            {
               _loc1_.styleName = "friendbookMenue";
               if(_loc2_)
               {
               }
               §§goto(addr95);
            }
            §§goto(addr100);
         }
         _loc1_.setStyle("verticalAlign","bottom");
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "tabOneLabel";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr90:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                        addr95:
                        this.tabOneLabel = _loc1_;
                        if(_loc3_)
                        {
                           addr100:
                           BindingManager.executeBindings(this,"tabOneLabel",this.tabOneLabel);
                        }
                     }
                     return _loc1_;
                  }
               }
            }
            §§goto(addr100);
         }
         §§goto(addr95);
      }
      
      private function _FriendBookPaperPopupSkin_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.paddingLeft = -1;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.paddingTop = 4;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.horizontalAlign = "left";
                     if(_loc2_)
                     {
                        _loc1_.mxmlContent = [this._FriendBookPaperPopupSkin_BriskImageDynaLib3_i(),this._FriendBookPaperPopupSkin_LocaLabel2_i()];
                        if(_loc3_)
                        {
                        }
                        addr102:
                        BindingManager.executeBindings(this,"tabTwoGroup",this.tabTwoGroup);
                        §§goto(addr108);
                     }
                  }
               }
            }
            addr75:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr108:
                  return _loc1_;
               }
            }
            this.tabTwoGroup = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr102);
         }
         _loc1_.id = "tabTwoGroup";
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr75);
         }
         §§goto(addr102);
      }
      
      private function _FriendBookPaperPopupSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "tabicon_friendsadd";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.id = "tabTwoIcon";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
            }
            this.tabTwoIcon = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"tabTwoIcon",this.tabTwoIcon);
         addr84:
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.text = "EINLADEN";
            if(_loc2_)
            {
               _loc1_.width = 150;
               if(!_loc3_)
               {
                  _loc1_.maxHeight = 13;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.styleName = "friendbookMenue";
                     if(_loc2_)
                     {
                        _loc1_.setStyle("verticalAlign","bottom");
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        addr89:
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                     addr104:
                     BindingManager.executeBindings(this,"tabTwoLabel",this.tabTwoLabel);
                  }
                  §§goto(addr110);
               }
               _loc1_.id = "tabTwoLabel";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr89);
                     }
                  }
               }
               §§goto(addr110);
            }
         }
         this.tabTwoLabel = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr104);
         }
         addr110:
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.paddingLeft = -1;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ && _loc2_)
               {
               }
            }
            _loc1_.horizontalAlign = "left";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr108);
         }
         _loc1_.paddingTop = 10;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._FriendBookPaperPopupSkin_BriskImageDynaLib4_i(),this._FriendBookPaperPopupSkin_LocaLabel3_i()];
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.id = "tabThreGroup";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr113);
                  }
               }
               §§goto(addr108);
            }
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr108:
            this.tabThreGroup = _loc1_;
            if(!_loc2_)
            {
               addr113:
               BindingManager.executeBindings(this,"tabThreGroup",this.tabThreGroup);
            }
            return _loc1_;
         }
         §§goto(addr113);
      }
      
      private function _FriendBookPaperPopupSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "icon_tab_letter";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.id = "tabThreIcon";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr68:
                  this.tabThreIcon = _loc1_;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr84);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr68);
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"tabThreIcon",this.tabThreIcon);
         addr84:
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.text = "MESSAGES";
            if(!_loc2_)
            {
               _loc1_.width = 150;
               if(!_loc2_)
               {
                  _loc1_.maxHeight = 13;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.styleName = "friendbookMenue";
               if(!_loc2_)
               {
                  _loc1_.setStyle("verticalAlign","bottom");
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "tabThreLabel";
                     if(!(_loc2_ && Boolean(this)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        addr95:
                        this.tabThreLabel = _loc1_;
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     BindingManager.executeBindings(this,"tabThreLabel",this.tabThreLabel);
                  }
               }
            }
            §§goto(addr111);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr95);
         }
         addr111:
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layerbase_bottom";
               if(_loc3_)
               {
               }
               §§goto(addr71);
            }
            _loc1_.width = 785;
            if(!_loc3_)
            {
               _loc1_.height = 396;
               if(_loc3_)
               {
               }
               addr68:
               _loc1_.document = this;
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               §§goto(addr68);
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_Group5_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.left = 25;
            if(!_loc3_)
            {
               _loc1_.right = 25;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 20;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               §§goto(addr93);
            }
            §§goto(addr88);
         }
         _loc1_.bottom = 18;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.id = "contentGroup";
            if(_loc3_)
            {
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               addr88:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr93);
            }
            §§goto(addr98);
         }
         addr93:
         this.contentGroup = _loc1_;
         if(!_loc3_)
         {
            addr98:
            BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
         }
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_ || _loc2_)
         {
            _loc1_.styleName = "back";
            if(!_loc3_)
            {
               _loc1_.top = 39;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.left = 20;
                  if(_loc2_)
                  {
                     _loc1_.visible = false;
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.id = "backButton";
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr99);
                  }
                  addr83:
                  this.backButton = _loc1_;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr99);
               }
            }
            BindingManager.executeBindings(this,"backButton",this.backButton);
            §§goto(addr99);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            addr99:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _FriendBookPaperPopupSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "close";
            if(_loc2_ || _loc3_)
            {
               _loc1_.top = 34;
               if(_loc2_)
               {
               }
               addr61:
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr78:
                  this.closeButton = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr94);
            }
            §§goto(addr88);
         }
         _loc1_.right = 20;
         if(!_loc3_)
         {
            _loc1_.id = "closeButton";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr61);
               }
               §§goto(addr78);
            }
         }
         addr88:
         BindingManager.executeBindings(this,"closeButton",this.closeButton);
         addr94:
         return _loc1_;
      }
      
      private function _FriendBookPaperPopupSkin_Button1_i() : Button
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Button = new Button();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.top = 0;
            if(!_loc2_)
            {
               _loc1_.left = 15;
               if(_loc3_)
               {
                  _loc1_.alpha = 0;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.height = 32;
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.width = 178;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.addEventListener("click",this.__actionButton1_click);
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.id = "actionButton1";
                        if(_loc2_)
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           _loc1_.document = this;
                           if(_loc3_ || _loc3_)
                           {
                           }
                           §§goto(addr122);
                        }
                     }
                  }
               }
            }
            §§goto(addr116);
         }
         this.actionButton1 = _loc1_;
         if(!_loc2_)
         {
            addr116:
            BindingManager.executeBindings(this,"actionButton1",this.actionButton1);
            §§goto(addr122);
         }
         addr122:
         return _loc1_;
      }
      
      public function __actionButton1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.clickAction1(param1);
         }
      }
      
      private function _FriendBookPaperPopupSkin_Button2_i() : Button
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Button = new Button();
         if(_loc2_ || _loc2_)
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
               _loc1_.left = 200;
               if(!_loc3_)
               {
                  _loc1_.alpha = 0;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr78:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                        addr115:
                        BindingManager.executeBindings(this,"actionButton",this.actionButton);
                     }
                  }
                  this.actionButton = _loc1_;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr115);
                  }
               }
               _loc1_.width = 178;
               addr49:
               if(!_loc3_)
               {
                  _loc1_.addEventListener("click",this.__actionButton_click);
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr73:
                     _loc1_.id = "actionButton";
                     if(!_loc3_)
                     {
                        §§goto(addr78);
                     }
                  }
                  §§goto(addr78);
               }
               §§goto(addr115);
            }
            return _loc1_;
         }
         _loc1_.height = 32;
         if(_loc2_)
         {
            §§goto(addr49);
         }
         §§goto(addr73);
      }
      
      public function __actionButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.clickAction(param1);
         }
      }
      
      private function _FriendBookPaperPopupSkin_Button3_i() : Button
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Button = new Button();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.top = 0;
            if(_loc3_)
            {
               _loc1_.left = 370;
               if(_loc3_)
               {
                  _loc1_.alpha = 0;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr91:
                  this.actionButton2 = _loc1_;
                  if(_loc3_)
                  {
                     addr96:
                     BindingManager.executeBindings(this,"actionButton2",this.actionButton2);
                  }
                  §§goto(addr102);
               }
               _loc1_.height = 32;
               if(!_loc2_)
               {
                  _loc1_.width = 178;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr102);
               }
               §§goto(addr69);
            }
            _loc1_.addEventListener("click",this.__actionButton2_click);
            if(_loc3_)
            {
               addr69:
               _loc1_.id = "actionButton2";
               if(_loc2_)
               {
               }
               §§goto(addr102);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr102:
               return _loc1_;
            }
            §§goto(addr96);
         }
         §§goto(addr91);
      }
      
      public function __actionButton2_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.clickAction2(param1);
         }
      }
      
      private function _FriendBookPaperPopupSkin_Group6_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.id = "moveArea";
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr73);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr68);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr68:
            this.moveArea = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr73);
         }
         addr73:
         BindingManager.executeBindings(this,"moveArea",this.moveArea);
         return _loc1_;
      }
      
      public function ___FriendBookPaperPopupSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.init();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get actionButton() : Button
      {
         return this._1022398728actionButton;
      }
      
      public function set actionButton(param1:Button) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1022398728actionButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1022398728actionButton = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"actionButton",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get actionButton1() : Button
      {
         return this._1629589545actionButton1;
      }
      
      public function set actionButton1(param1:Button) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1629589545actionButton1;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr78);
         }
         this._1629589545actionButton1 = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"actionButton1",_loc2_,param1));
               }
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get actionButton2() : Button
      {
         return this._1629589546actionButton2;
      }
      
      public function set actionButton2(param1:Button) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1629589546actionButton2;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1629589546actionButton2 = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"actionButton2",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get backButton() : DynamicImageButton
      {
         return this._1906413305backButton;
      }
      
      public function set backButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1906413305backButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backButton",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1906413305backButton = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get closeButton() : DynamicImageButton
      {
         return this._312699062closeButton;
      }
      
      public function set closeButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._312699062closeButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._312699062closeButton = param1;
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
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"closeButton",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._809612678contentGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._809612678contentGroup = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get moveArea() : Group
      {
         return this._104976386moveArea;
      }
      
      public function set moveArea(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._104976386moveArea;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     addr64:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moveArea",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._104976386moveArea = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            §§goto(addr53);
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get sideMenu() : Group
      {
         return this._216916822sideMenu;
      }
      
      public function set sideMenu(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._216916822sideMenu;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._216916822sideMenu = param1;
                  if(!_loc4_)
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
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sideMenu",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get tabBar() : BriskImageDynaLib
      {
         return this._881418178tabBar;
      }
      
      public function set tabBar(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._881418178tabBar;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._881418178tabBar = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tabBar",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get tabOneGroup() : HGroup
      {
         return this._1133061742tabOneGroup;
      }
      
      public function set tabOneGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1133061742tabOneGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1133061742tabOneGroup = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tabOneGroup",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get tabOneIcon() : BriskImageDynaLib
      {
         return this._1210330454tabOneIcon;
      }
      
      public function set tabOneIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1210330454tabOneIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1210330454tabOneIcon = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tabOneIcon",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get tabOneLabel() : LocaLabel
      {
         return this._1137159907tabOneLabel;
      }
      
      public function set tabOneLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1137159907tabOneLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1137159907tabOneLabel = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tabOneLabel",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get tabThreGroup() : HGroup
      {
         return this._2077196541tabThreGroup;
      }
      
      public function set tabThreGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2077196541tabThreGroup;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._2077196541tabThreGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tabThreGroup",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get tabThreIcon() : BriskImageDynaLib
      {
         return this._625775477tabThreIcon;
      }
      
      public function set tabThreIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._625775477tabThreIcon;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tabThreIcon",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._625775477tabThreIcon = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get tabThreLabel() : LocaLabel
      {
         return this._2073098376tabThreLabel;
      }
      
      public function set tabThreLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2073098376tabThreLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._2073098376tabThreLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tabThreLabel",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get tabTwoGroup() : HGroup
      {
         return this._941068872tabTwoGroup;
      }
      
      public function set tabTwoGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._941068872tabTwoGroup;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this._941068872tabTwoGroup = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tabTwoGroup",_loc2_,param1));
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get tabTwoIcon() : BriskImageDynaLib
      {
         return this._800881776tabTwoIcon;
      }
      
      public function set tabTwoIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._800881776tabTwoIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._800881776tabTwoIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tabTwoIcon",_loc2_,param1));
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr42);
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get tabTwoLabel() : LocaLabel
      {
         return this._945167037tabTwoLabel;
      }
      
      public function set tabTwoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._945167037tabTwoLabel;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._945167037tabTwoLabel = param1;
                  if(_loc3_ || _loc3_)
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tabTwoLabel",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : FriendBookPaperPopupWindow
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:FriendBookPaperPopupWindow) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || _loc3_)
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
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr77:
      }
   }
}

