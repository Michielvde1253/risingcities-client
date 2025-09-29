package net.bigpoint.cityrama.view.schoolBook.ui.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.HeaderComponentSmall;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.schoolBook.ui.events.SchoolBookEvent;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class SchoolBookNotAssignableContentRight extends Group
   {
      private var _1474880769assignButton:MultistateButton;
      
      private var _1682553352bottomText:LocaLabel;
      
      private var _1112078072fireButton:MultistateButton;
      
      private var _1846981337informationHeader:HeaderComponentSmall;
      
      private var _1139881950topText:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ProfessionalDTO;
      
      public function SchoolBookNotAssignableContentRight()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
            }
            §§goto(addr81);
         }
         this.percentWidth = 100;
         if(!(_loc1_ && _loc1_))
         {
            this.percentHeight = 100;
            if(!_loc1_)
            {
               this.mxmlContent = [this._SchoolBookNotAssignableContentRight_BriskImageDynaLib1_c(),this._SchoolBookNotAssignableContentRight_VGroup1_c(),this._SchoolBookNotAssignableContentRight_HGroup3_c(),this._SchoolBookNotAssignableContentRight_BriskMCDynaLib1_c()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr81);
         }
         addr81:
         this.addEventListener("creationComplete",this.___SchoolBookNotAssignableContentRight_Group1_creationComplete);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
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
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this.fireButton.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook","rcl.tooltips.schoolBook.fireSpecialist");
            if(_loc2_ || _loc2_)
            {
               this.informationHeader.label = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.emergencyOff.header.capital");
               if(_loc1_ && Boolean(this))
               {
               }
            }
            §§goto(addr93);
         }
         this.assignButton.label = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.assign");
         if(_loc2_ || _loc2_)
         {
            this.topText.text = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.emergencyOff.text.top");
            if(!_loc1_)
            {
               this.bottomText.text = LocaUtils.getString("rcl.education.schoolBook","rcl.education.schoolBook.emergencyOff.text.bottom");
            }
         }
         addr93:
      }
      
      private function handleFireProfessionalClick() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SchoolBookEvent = null;
         if(_loc2_ || Boolean(this))
         {
            if(!this._data)
            {
            }
            §§goto(addr51);
         }
         _loc1_ = new SchoolBookEvent(SchoolBookEvent.FIRE_PROFESSIONAL,true);
         if(_loc2_)
         {
            _loc1_.pDTO = this._data;
            if(!_loc3_)
            {
               dispatchEvent(_loc1_);
            }
         }
         addr51:
      }
      
      public function set data(param1:ProfessionalDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._data = param1;
         }
      }
      
      private function _SchoolBookNotAssignableContentRight_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaBmpSourceName = "bg_blue_finished";
            if(_loc3_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.dynaLibName = "gui_popups_schoolBook";
         if(!_loc2_)
         {
            _loc1_.width = 372;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.height = 280;
               if(_loc3_)
               {
               }
            }
            §§goto(addr64);
         }
         addr64:
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookNotAssignableContentRight_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 372;
            if(_loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.height = 280;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.paddingLeft = 10;
            if(!_loc2_)
            {
               _loc1_.paddingRight = 10;
               if(_loc3_ || _loc2_)
               {
                  addr62:
                  _loc1_.gap = 0;
                  if(!_loc2_)
                  {
                     addr67:
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.mxmlContent = [this._SchoolBookNotAssignableContentRight_Group2_c(),this._SchoolBookNotAssignableContentRight_VGroup2_c()];
                        if(_loc2_ && _loc3_)
                        {
                        }
                        §§goto(addr106);
                     }
                     §§goto(addr103);
                  }
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr103:
                        _loc1_.document = this;
                        §§goto(addr106);
                     }
                  }
                  §§goto(addr106);
               }
            }
            addr106:
            return _loc1_;
         }
         §§goto(addr67);
      }
      
      private function _SchoolBookNotAssignableContentRight_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 40;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._SchoolBookNotAssignableContentRight_HeaderComponentSmall1_i()];
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr61);
            }
         }
         addr61:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SchoolBookNotAssignableContentRight_HeaderComponentSmall1_i() : HeaderComponentSmall
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HeaderComponentSmall = new HeaderComponentSmall();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            addr40:
            _loc1_.bottom = 4;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr57);
            }
            this.informationHeader = _loc1_;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr99);
         }
         _loc1_.textHAlign = "center";
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr40);
         }
         addr57:
         _loc1_.id = "informationHeader";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr99:
               BindingManager.executeBindings(this,"informationHeader",this.informationHeader);
               §§goto(addr105);
            }
         }
         _loc1_.document = this;
         if(_loc2_ && Boolean(_loc1_))
         {
         }
         addr105:
         return _loc1_;
      }
      
      private function _SchoolBookNotAssignableContentRight_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.height = 230;
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                     addr77:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr80);
            }
            _loc1_.mxmlContent = [this._SchoolBookNotAssignableContentRight_HGroup1_c(),this._SchoolBookNotAssignableContentRight_HGroup2_c()];
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr77);
            }
         }
         addr80:
         return _loc1_;
      }
      
      private function _SchoolBookNotAssignableContentRight_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentHeight = 50;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 80;
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.mxmlContent = [this._SchoolBookNotAssignableContentRight_LocaLabel1_i()];
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _SchoolBookNotAssignableContentRight_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "thirteenDarkCenter";
            if(_loc2_)
            {
            }
            addr74:
            this.topText = _loc1_;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr84:
               BindingManager.executeBindings(this,"topText",this.topText);
            }
            §§goto(addr90);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            _loc1_.id = "topText";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr84);
                  }
               }
            }
            addr90:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _SchoolBookNotAssignableContentRight_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentHeight = 50;
            if(_loc2_)
            {
               _loc1_.percentWidth = 80;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.verticalAlign = "top";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  _loc1_.mxmlContent = [this._SchoolBookNotAssignableContentRight_LocaLabel2_i()];
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr98);
            }
            §§goto(addr95);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr95:
               _loc1_.document = this;
               §§goto(addr98);
            }
         }
         addr98:
         return _loc1_;
      }
      
      private function _SchoolBookNotAssignableContentRight_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "thirteenBlueCenter";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.id = "bottomText";
                  if(_loc3_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                        addr74:
                        BindingManager.executeBindings(this,"bottomText",this.bottomText);
                     }
                  }
               }
               §§goto(addr80);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr80);
         }
         this.bottomText = _loc1_;
         if(_loc3_)
         {
            §§goto(addr74);
         }
         addr80:
         return _loc1_;
      }
      
      private function _SchoolBookNotAssignableContentRight_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               §§goto(addr78);
            }
            §§goto(addr47);
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc2_)
         {
            addr47:
            _loc1_.bottom = 5;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._SchoolBookNotAssignableContentRight_MultistateButton1_i(),this._SchoolBookNotAssignableContentRight_MultistateButton2_i()];
               if(_loc3_)
               {
                  addr68:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr78);
            }
            addr78:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _SchoolBookNotAssignableContentRight_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.libNameLeft = "gui_popups_schoolBook";
            if(_loc2_)
            {
               _loc1_.imageNameLeft = "white_x_icon";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.styleName = "abort";
                  if(_loc2_)
                  {
                  }
               }
               addr51:
               _loc1_.addEventListener("click",this.__fireButton_click);
               if(!_loc3_)
               {
                  addr58:
                  _loc1_.id = "fireButton";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr101);
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr101);
                  }
               }
               this.fireButton = _loc1_;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr101);
            }
            BindingManager.executeBindings(this,"fireButton",this.fireButton);
            addr101:
            return _loc1_;
         }
         _loc1_.width = 42;
         if(!_loc3_)
         {
            §§goto(addr51);
         }
         §§goto(addr58);
      }
      
      public function __fireButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleFireProfessionalClick();
         }
      }
      
      private function _SchoolBookNotAssignableContentRight_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.libNameLeft = "gui_popups_FriendBook";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.imageNameLeft = "button_icon_checkmark";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.width = 200;
                  if(!_loc3_)
                  {
                     _loc1_.enabled = false;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
            }
            addr83:
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr88);
            }
            §§goto(addr93);
         }
         _loc1_.id = "assignButton";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr93);
            }
            addr88:
            this.assignButton = _loc1_;
            if(_loc2_)
            {
               addr93:
               BindingManager.executeBindings(this,"assignButton",this.assignButton);
            }
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _SchoolBookNotAssignableContentRight_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaMCSourceName = "stickytape_right";
               if(_loc3_)
               {
               }
               §§goto(addr59);
            }
            _loc1_.top = 80;
            if(_loc3_ || _loc2_)
            {
               §§goto(addr59);
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr69:
               _loc1_.document = this;
               §§goto(addr59);
            }
         }
         addr59:
         _loc1_.right = 3;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      public function ___SchoolBookNotAssignableContentRight_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get assignButton() : MultistateButton
      {
         return this._1474880769assignButton;
      }
      
      public function set assignButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1474880769assignButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1474880769assignButton = param1;
                  if(_loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"assignButton",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomText() : LocaLabel
      {
         return this._1682553352bottomText;
      }
      
      public function set bottomText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1682553352bottomText;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1682553352bottomText = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomText",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get fireButton() : MultistateButton
      {
         return this._1112078072fireButton;
      }
      
      public function set fireButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1112078072fireButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1112078072fireButton = param1;
                  if(_loc4_ && Boolean(param1))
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fireButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get informationHeader() : HeaderComponentSmall
      {
         return this._1846981337informationHeader;
      }
      
      public function set informationHeader(param1:HeaderComponentSmall) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1846981337informationHeader;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"informationHeader",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._1846981337informationHeader = param1;
         if(_loc3_)
         {
            §§goto(addr53);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get topText() : LocaLabel
      {
         return this._1139881950topText;
      }
      
      public function set topText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1139881950topText;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1139881950topText = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topText",_loc2_,param1));
            }
         }
         addr72:
      }
   }
}

