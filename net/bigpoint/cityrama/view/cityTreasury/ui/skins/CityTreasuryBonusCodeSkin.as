package net.bigpoint.cityrama.view.cityTreasury.ui.skins
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.cityTreasury.event.BonusCodeEvent;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryContentComponent;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DebossedBackgroundComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.TextInputCursorSave;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.filters.GlowFilter;
   import spark.skins.SparkSkin;
   
   public class CityTreasuryBonusCodeSkin extends SparkSkin
   {
      private var _693351384bigItemBg:BriskImageDynaLib;
      
      private var _1138409996bigItemGroup:Group;
      
      private var _748427390bonusCodeInput:TextInputCursorSave;
      
      private var _1618067916errorLabel:LocaLabel;
      
      private var _1166031975headerLabel:LocaLabel;
      
      private var _8439162mainText:LocaLabel;
      
      private var _807087456packGfx:BriskImageDynaLib;
      
      private var _1082037139purchaseButton:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _stdValueLabel:String;
      
      private var _213507019hostComponent:CityTreasuryContentComponent;
      
      public function CityTreasuryBonusCodeSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(!(_loc2_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr72);
            }
            this.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               this.percentHeight = 100;
               if(!_loc2_)
               {
                  §§goto(addr72);
               }
            }
            §§goto(addr72);
         }
         this.addEventListener("creationComplete",this.___CityTreasuryBonusCodeSkin_SparkSkin1_creationComplete);
         addr72:
         this.mxmlContent = [this._CityTreasuryBonusCodeSkin_HGroup1_c()];
         if(_loc1_)
         {
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc3_))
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
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._stdValueLabel = LocaUtils.getString("rcl.booklayer.specialrebuy","rcl.booklayer.specialrebuy.bonuscode.inputfield.default");
            if(_loc3_)
            {
               §§push(this.bonusCodeInput);
               if(!_loc2_)
               {
                  §§pop().setStyle("backgroundAlpha",0);
                  if(!_loc2_)
                  {
                     §§push(this.bonusCodeInput);
                     if(_loc2_)
                     {
                     }
                     addr64:
                     §§pop().text = this._stdValueLabel;
                  }
               }
               §§pop().filters = [new GlowFilter(0,1,2,2,10)];
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
            §§push(this.bonusCodeInput);
         }
      }
      
      private function sendBonusCode(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            this.errorLabel.text = "";
         }
         var _loc2_:BonusCodeEvent = new BonusCodeEvent(BonusCodeEvent.BONUS_CODE_SEND,true,true);
         if(!(_loc3_ && _loc3_))
         {
            _loc2_.bonusCode = this.bonusCodeInput.text;
            if(_loc4_)
            {
               §§push(_loc2_.bonusCode);
               if(!_loc3_)
               {
                  §§push("");
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     §§push(§§pop() == §§pop());
                     if(!_loc3_)
                     {
                        §§push(!§§pop());
                        if(_loc3_)
                        {
                        }
                        addr99:
                        §§push(!§§pop());
                        if(!_loc3_)
                        {
                           addr102:
                           §§push(§§pop());
                           if(_loc4_)
                           {
                              addr137:
                              if(§§pop())
                              {
                                 if(_loc4_)
                                 {
                                    §§pop();
                                    if(!(_loc3_ && Boolean(_loc2_)))
                                    {
                                       §§push(_loc2_.bonusCode);
                                       if(_loc3_ && _loc3_)
                                       {
                                       }
                                       addr151:
                                       §§push(§§pop() == this._stdValueLabel);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                 }
                                 addr163:
                                 §§push(!§§pop());
                              }
                              §§push(§§pop());
                           }
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                                 addr141:
                                 §§pop();
                                 addr172:
                                 if(_loc4_ || _loc3_)
                                 {
                                    §§goto(addr151);
                                    §§push(_loc2_.bonusCode);
                                 }
                                 dispatchEvent(_loc2_);
                                 if(_loc4_)
                                 {
                                 }
                              }
                              §§goto(addr163);
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc4_ || Boolean(_loc2_))
                           {
                              §§goto(addr172);
                           }
                        }
                     }
                     §§push(§§pop());
                     if(_loc4_)
                     {
                        if(§§pop())
                        {
                           if(_loc4_ || _loc3_)
                           {
                              §§pop();
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(_loc2_.bonusCode);
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§push(" ");
                                 }
                              }
                           }
                        }
                     }
                     §§goto(addr102);
                  }
                  §§push(§§pop() == §§pop());
                  if(_loc4_)
                  {
                     §§goto(addr99);
                  }
                  §§goto(addr141);
               }
               §§push(§§pop() == null);
               if(_loc4_)
               {
                  §§push(!§§pop());
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr163);
               }
               §§goto(addr137);
            }
            this.bonusCodeInput.text = this._stdValueLabel;
         }
      }
      
      private function handleBonusCodeClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(this.bonusCodeInput);
            if(!_loc3_)
            {
               if(§§pop().text == this._stdValueLabel)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(this.bonusCodeInput);
                  }
               }
            }
            §§pop().text = "";
         }
      }
      
      private function _CityTreasuryBonusCodeSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && Boolean(this))
               {
               }
               addr73:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr78:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.gap = 3;
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_VGroup1_c(),this._CityTreasuryBonusCodeSkin_Group2_c()];
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr78);
         }
         §§goto(addr73);
      }
      
      private function _CityTreasuryBonusCodeSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "top";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_Group1_i()];
                  if(!(_loc3_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_BriskImageDynaLib1_i(),this._CityTreasuryBonusCodeSkin_HGroup2_c()];
            if(_loc3_)
            {
               _loc1_.id = "bigItemGroup";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr74);
         }
         this.bigItemGroup = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"bigItemGroup",this.bigItemGroup);
         }
         addr74:
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "special_cardboard_big";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.id = "bigItemBg";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr94);
               }
               addr88:
               BindingManager.executeBindings(this,"bigItemBg",this.bigItemBg);
               §§goto(addr94);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr94);
            }
         }
         this.bigItemBg = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr88);
         }
         addr94:
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
               }
            }
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr99);
               }
               §§goto(addr86);
            }
         }
         _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_BriskImageDynaLib2_i()];
         if(!_loc2_)
         {
            addr86:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr99);
         }
         addr99:
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc3_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.id = "packGfx";
         if(_loc3_ || Boolean(_loc1_))
         {
            addr42:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr59:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr80);
               }
            }
            this.packGfx = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               BindingManager.executeBindings(this,"packGfx",this.packGfx);
            }
            addr80:
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _CityTreasuryBonusCodeSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.height = 310;
               if(_loc3_)
               {
               }
               addr77:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_DebossedBackgroundComponent1_c(),this._CityTreasuryBonusCodeSkin_VGroup2_c()];
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_DebossedBackgroundComponent1_c() : DebossedBackgroundComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DebossedBackgroundComponent = new DebossedBackgroundComponent();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentHeight = 98;
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr112);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.paddingTop = 10;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 95;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_Group3_c(),this._CityTreasuryBonusCodeSkin_HGroup4_c(),this._CityTreasuryBonusCodeSkin_Group4_c(),this._CityTreasuryBonusCodeSkin_MultistateButton1_i(),this._CityTreasuryBonusCodeSkin_HGroup7_c()];
               addr77:
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr104:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr112);
               }
            }
            _loc1_.document = this;
            addr112:
            return _loc1_;
         }
         _loc1_.percentHeight = 80;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr77);
         }
         §§goto(addr104);
      }
      
      private function _CityTreasuryBonusCodeSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.height = 40;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_BlueBarComponent1_c(),this._CityTreasuryBonusCodeSkin_HGroup3_c()];
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               addr72:
               _loc1_.document = this;
            }
            §§goto(addr75);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr72);
            }
         }
         addr75:
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr67);
            }
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 90;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr101);
            }
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr91);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_LocaLabel1_i()];
            if(!_loc2_)
            {
               addr91:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr101);
                  }
               }
            }
            §§goto(addr101);
         }
         addr101:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr51);
         }
         _loc1_.styleName = "InfoBarStyle";
         if(!_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_)
            {
            }
            §§goto(addr83);
         }
         _loc1_.id = "headerLabel";
         if(_loc2_)
         {
            addr51:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  addr68:
                  _loc1_.document = this;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr89);
               }
            }
            this.headerLabel = _loc1_;
            if(!_loc3_)
            {
               addr83:
               BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _CityTreasuryBonusCodeSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.percentWidth = 95;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.height = 100;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  addr90:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            §§goto(addr103);
         }
         _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_LocaLabel2_i()];
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr90);
         }
         addr103:
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.styleName = "miniLayerFlavourTextXpresso";
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 4;
            if(!_loc2_)
            {
               _loc1_.id = "mainText";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr84);
            }
            §§goto(addr94);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr84);
         }
         addr84:
         this.mainText = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            addr94:
            BindingManager.executeBindings(this,"mainText",this.mainText);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 300;
            if(!_loc3_)
            {
               _loc1_.height = 34;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_HGroup5_c(),this._CityTreasuryBonusCodeSkin_HGroup6_c()];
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
      
      private function _CityTreasuryBonusCodeSkin_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr75:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr80:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_BriskImageDynaLib3_c(),this._CityTreasuryBonusCodeSkin_BriskImageDynaLib4_c(),this._CityTreasuryBonusCodeSkin_BriskImageDynaLib5_c()];
            if(_loc3_)
            {
               §§goto(addr75);
            }
            §§goto(addr80);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc2_)
            {
            }
            _loc1_.percentHeight = 100;
            §§goto(addr46);
         }
         _loc1_.dynaBmpSourceName = "bonuscode_left";
         if(_loc2_ || _loc3_)
         {
            addr46:
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr63:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr76);
            }
            _loc1_.document = this;
            addr76:
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _CityTreasuryBonusCodeSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "bonuscode_middle";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
                  addr64:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        addr74:
                        _loc1_.document = this;
                     }
                  }
               }
            }
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               §§goto(addr64);
            }
            §§goto(addr74);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc2_)
            {
            }
            addr59:
            _loc1_.document = this;
            §§goto(addr62);
         }
         _loc1_.dynaBmpSourceName = "bonuscode_right";
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            addr62:
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _CityTreasuryBonusCodeSkin_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
                  addr57:
                  _loc1_.paddingLeft = 10;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr109);
               }
               §§goto(addr94);
            }
            _loc1_.percentHeight = 90;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr57);
            }
         }
         _loc1_.paddingRight = 10;
         if(!_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_ || _loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && Boolean(this)))
               {
                  addr94:
                  _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_TextInputCursorSave1_i()];
                  if(!_loc2_)
                  {
                     addr101:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr109);
                  }
                  _loc1_.document = this;
                  addr109:
                  return _loc1_;
               }
            }
         }
         §§goto(addr101);
      }
      
      private function _CityTreasuryBonusCodeSkin_TextInputCursorSave1_i() : TextInputCursorSave
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TextInputCursorSave = new TextInputCursorSave();
         if(_loc3_)
         {
            _loc1_.selectable = true;
            if(_loc3_)
            {
               _loc1_.styleName = "numStepper";
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.addEventListener("click",this.__bonusCodeInput_click);
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.id = "bonusCodeInput";
                        if(!_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_ || Boolean(this))
                              {
                              }
                           }
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr97);
         }
         this.bonusCodeInput = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"bonusCodeInput",this.bonusCodeInput);
         }
         addr97:
         return _loc1_;
      }
      
      public function __bonusCodeInput_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.handleBonusCodeClick(param1);
         }
      }
      
      private function _CityTreasuryBonusCodeSkin_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.width = 188;
            if(_loc2_)
            {
               _loc1_.addEventListener("click",this.__purchaseButton_click);
               if(!_loc3_)
               {
                  _loc1_.id = "purchaseButton";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  addr70:
                  BindingManager.executeBindings(this,"purchaseButton",this.purchaseButton);
               }
               addr65:
               this.purchaseButton = _loc1_;
               if(_loc2_)
               {
                  §§goto(addr70);
               }
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr65);
            }
            §§goto(addr70);
         }
         return _loc1_;
      }
      
      public function __purchaseButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.sendBonusCode(param1);
         }
      }
      
      private function _CityTreasuryBonusCodeSkin_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 90;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.height = 40;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr98);
               }
            }
            §§goto(addr78);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && _loc3_))
         {
            addr78:
            _loc1_.mxmlContent = [this._CityTreasuryBonusCodeSkin_LocaLabel3_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr98);
         }
         addr98:
         return _loc1_;
      }
      
      private function _CityTreasuryBonusCodeSkin_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "orangeElevenCenter";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr99);
               }
               §§goto(addr88);
            }
         }
         _loc1_.id = "errorLabel";
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr88:
            this.errorLabel = _loc1_;
            if(!_loc3_)
            {
               addr93:
               BindingManager.executeBindings(this,"errorLabel",this.errorLabel);
            }
            addr99:
            return _loc1_;
         }
         §§goto(addr93);
      }
      
      public function ___CityTreasuryBonusCodeSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bigItemBg() : BriskImageDynaLib
      {
         return this._693351384bigItemBg;
      }
      
      public function set bigItemBg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._693351384bigItemBg;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigItemBg",_loc2_,param1));
            }
            §§goto(addr50);
         }
         this._693351384bigItemBg = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr50:
            return;
         }
         §§goto(addr42);
      }
      
      [Bindable(event="propertyChange")]
      public function get bigItemGroup() : Group
      {
         return this._1138409996bigItemGroup;
      }
      
      public function set bigItemGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1138409996bigItemGroup;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1138409996bigItemGroup = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigItemGroup",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bonusCodeInput() : TextInputCursorSave
      {
         return this._748427390bonusCodeInput;
      }
      
      public function set bonusCodeInput(param1:TextInputCursorSave) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._748427390bonusCodeInput;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bonusCodeInput",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._748427390bonusCodeInput = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get errorLabel() : LocaLabel
      {
         return this._1618067916errorLabel;
      }
      
      public function set errorLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1618067916errorLabel;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"errorLabel",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1618067916errorLabel = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get headerLabel() : LocaLabel
      {
         return this._1166031975headerLabel;
      }
      
      public function set headerLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1166031975headerLabel;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1166031975headerLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerLabel",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainText() : LocaLabel
      {
         return this._8439162mainText;
      }
      
      public function set mainText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._8439162mainText;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._8439162mainText = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainText",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get packGfx() : BriskImageDynaLib
      {
         return this._807087456packGfx;
      }
      
      public function set packGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._807087456packGfx;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr72);
         }
         this._807087456packGfx = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(this))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"packGfx",_loc2_,param1));
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get purchaseButton() : MultistateButton
      {
         return this._1082037139purchaseButton;
      }
      
      public function set purchaseButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1082037139purchaseButton;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this._1082037139purchaseButton = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"purchaseButton",_loc2_,param1));
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : CityTreasuryContentComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:CityTreasuryContentComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
      }
   }
}

