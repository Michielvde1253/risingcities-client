package net.bigpoint.cityrama.view.cityTreasury.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.SolidColor;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryContentComponent;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryPackItemRenderer;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DebossedBackgroundComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.primitives.Rect;
   import spark.skins.SparkSkin;
   
   public class CityTreasuryInternalPackSkin extends SparkSkin
   {
      private var _693351384bigItemBg:BriskImageDynaLib;
      
      private var _1138409996bigItemGroup:Group;
      
      private var _1664307000blueHeaderGroup:Group;
      
      private var _1166031975headerLabel:LocaLabel;
      
      private var _784021346itemInfoGroup:VGroup;
      
      private var _691190551listHeaderLabel:LocaLabel;
      
      private var _8439162mainText:LocaLabel;
      
      private var _241268558oldPriceLabel:LocaLabel;
      
      private var _807087456packGfx:BriskImageDynaLib;
      
      private var _979153895packIconGfx:BriskImageDynaLib;
      
      private var _750244439packList:List;
      
      private var _1481293013priceLabel:LocaLabel;
      
      private var _2125985571priceLine:Rect;
      
      private var _1082037139purchaseButton:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:CityTreasuryContentComponent;
      
      public function CityTreasuryInternalPackSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc2_ || Boolean(this))
               {
                  this.percentWidth = 100;
                  if(_loc2_)
                  {
                     this.percentHeight = 100;
                     if(_loc1_ && _loc1_)
                     {
                     }
                  }
               }
            }
            this.mxmlContent = [this._CityTreasuryInternalPackSkin_VGroup1_c()];
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
               §§goto(addr48);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr48:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function _CityTreasuryInternalPackSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            addr69:
            _loc1_.document = this;
            §§goto(addr72);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_)
         {
            _loc1_.gap = 3;
            if(_loc3_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_HGroup1_c(),this._CityTreasuryInternalPackSkin_Group6_c(),this._CityTreasuryInternalPackSkin_List1_i()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr72:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _CityTreasuryInternalPackSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_Group1_i(),this._CityTreasuryInternalPackSkin_Group2_c()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_BriskImageDynaLib1_i(),this._CityTreasuryInternalPackSkin_HGroup2_c(),this._CityTreasuryInternalPackSkin_BriskImageDynaLib3_i()];
            if(_loc3_)
            {
               _loc1_.id = "bigItemGroup";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr75:
               BindingManager.executeBindings(this,"bigItemGroup",this.bigItemGroup);
               §§goto(addr81);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            addr81:
            return _loc1_;
         }
         this.bigItemGroup = _loc1_;
         if(_loc2_ && _loc3_)
         {
         }
         §§goto(addr75);
      }
      
      private function _CityTreasuryInternalPackSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.dynaBmpSourceName = "special_cardboard_big";
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.id = "bigItemBg";
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr69:
                     _loc1_.document = this;
                     if(!_loc2_)
                     {
                        addr74:
                        this.bigItemBg = _loc1_;
                        if(!(_loc2_ && _loc3_))
                        {
                           addr84:
                           BindingManager.executeBindings(this,"bigItemBg",this.bigItemBg);
                        }
                     }
                     return _loc1_;
                  }
               }
               §§goto(addr74);
            }
         }
         §§goto(addr84);
      }
      
      private function _CityTreasuryInternalPackSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr88);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr68:
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_BriskImageDynaLib2_i()];
               if(_loc2_)
               {
               }
               §§goto(addr88);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr88);
         }
         addr88:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc3_)
            {
               _loc1_.id = "packGfx";
               if(_loc3_)
               {
               }
               addr49:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr65);
            }
            §§goto(addr54);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         addr54:
         this.packGfx = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"packGfx",this.packGfx);
         }
         addr65:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "packIconGfx";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  this.packIconGfx = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr74);
               }
            }
         }
         BindingManager.executeBindings(this,"packIconGfx",this.packIconGfx);
         addr74:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 190;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr73);
            }
         }
         _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_DebossedBackgroundComponent1_c(),this._CityTreasuryInternalPackSkin_VGroup2_i()];
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr73);
         }
         addr73:
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_DebossedBackgroundComponent1_c() : DebossedBackgroundComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DebossedBackgroundComponent = new DebossedBackgroundComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 195;
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_VGroup2_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.verticalAlign = "bottom";
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_VGroup3_c(),this._CityTreasuryInternalPackSkin_Group5_c()];
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr65:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.id = "itemInfoGroup";
                  if(_loc2_)
                  {
                     §§goto(addr65);
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            this.itemInfoGroup = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr98);
         }
         BindingManager.executeBindings(this,"itemInfoGroup",this.itemInfoGroup);
         addr98:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.paddingTop = 10;
                  if(_loc3_)
                  {
                     _loc1_.gap = 10;
                     if(_loc3_)
                     {
                        _loc1_.percentWidth = 100;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr103);
                     }
                     addr90:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                     §§goto(addr103);
                  }
               }
            }
            §§goto(addr100);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_Group3_i(),this._CityTreasuryInternalPackSkin_HGroup4_c(),this._CityTreasuryInternalPackSkin_HGroup5_c()];
            if(!_loc2_)
            {
               §§goto(addr90);
            }
         }
         addr100:
         _loc1_.document = this;
         addr103:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_Group3_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 40;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 95;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_BlueBarComponent1_c(),this._CityTreasuryInternalPackSkin_HGroup3_c()];
                  if(!_loc3_)
                  {
                     _loc1_.id = "blueHeaderGroup";
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     §§goto(addr98);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     addr92:
                     BindingManager.executeBindings(this,"blueHeaderGroup",this.blueHeaderGroup);
                     §§goto(addr98);
                  }
               }
               _loc1_.document = this;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr98);
            }
         }
         this.blueHeaderGroup = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr92);
         }
         addr98:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_LocaLabel1_i()];
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr80);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr80);
            }
         }
         addr80:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "InfoBarStyle";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.maxDisplayedLines = 1;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.percentWidth = 95;
                  if(_loc3_)
                  {
                     _loc1_.id = "headerLabel";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr90);
                  }
               }
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ && Boolean(this))
               {
               }
               addr84:
               BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
            }
            §§goto(addr90);
         }
         this.headerLabel = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr84);
         }
         addr90:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr94);
               }
            }
            §§goto(addr81);
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_LocaLabel2_i()];
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr91);
         }
         addr81:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               addr91:
               _loc1_.document = this;
            }
         }
         addr94:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourTextXpresso";
            if(_loc2_)
            {
               _loc1_.percentWidth = 90;
               if(_loc2_)
               {
                  _loc1_.maxDisplayedLines = 3;
                  if(!_loc3_)
                  {
                     _loc1_.id = "mainText";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this.mainText = _loc1_;
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"mainText",this.mainText);
         addr79:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr90:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               addr100:
               _loc1_.document = this;
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_Group4_c(),this._CityTreasuryInternalPackSkin_LocaLabel4_i(),this._CityTreasuryInternalPackSkin_BriskImageDynaLib4_c()];
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr90);
               }
            }
            §§goto(addr100);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.minWidth = 15;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_LocaLabel3_i(),this._CityTreasuryInternalPackSkin_Rect1_i()];
               if(_loc3_ || _loc3_)
               {
               }
               addr68:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr68);
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "priceTreasuryOld";
            if(_loc3_)
            {
            }
            §§goto(addr100);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            _loc1_.visible = false;
            if(_loc3_)
            {
               _loc1_.includeInLayout = false;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.id = "oldPriceLabel";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               this.oldPriceLabel = _loc1_;
               if(_loc3_ || _loc3_)
               {
               }
            }
            BindingManager.executeBindings(this,"oldPriceLabel",this.oldPriceLabel);
         }
         addr100:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_Rect1_i() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(_loc2_)
         {
            _loc1_.height = 2;
            if(!_loc3_)
            {
               _loc1_.left = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc2_)
                  {
                     _loc1_.top = 4;
                     if(_loc2_)
                     {
                        _loc1_.percentWidth = 100;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     addr66:
                     _loc1_.includeInLayout = false;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.fill = this._CityTreasuryInternalPackSkin_SolidColor1_c();
                        if(!(_loc3_ && _loc3_))
                        {
                           addr94:
                           _loc1_.initialized(this,"priceLine");
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     this.priceLine = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"priceLine",this.priceLine);
               }
            }
            _loc1_.visible = false;
            if(!_loc3_)
            {
               §§goto(addr66);
            }
            §§goto(addr94);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_SolidColor1_c() : SolidColor
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColor = new SolidColor();
         if(_loc3_)
         {
            _loc1_.color = 16733995;
         }
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "priceTreasury";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.id = "priceLabel";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr74:
               this.priceLabel = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"priceLabel",this.priceLabel);
               }
               §§goto(addr85);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr85:
               return _loc1_;
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
         }
         §§goto(addr74);
      }
      
      private function _CityTreasuryInternalPackSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "layer_rc_icon";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_MultistateButton1_i()];
               if(_loc3_ && _loc3_)
               {
               }
               addr48:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr48);
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 188;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
               }
               addr51:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     addr68:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this.purchaseButton = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr84);
            }
            BindingManager.executeBindings(this,"purchaseButton",this.purchaseButton);
            addr84:
            return _loc1_;
         }
         _loc1_.id = "purchaseButton";
         if(!_loc3_)
         {
            §§goto(addr51);
         }
         §§goto(addr68);
      }
      
      private function _CityTreasuryInternalPackSkin_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.height = 24;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_BlueBarComponent2_c(),this._CityTreasuryInternalPackSkin_HGroup6_c()];
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr81);
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               addr78:
               _loc1_.document = this;
               §§goto(addr81);
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_BlueBarComponent2_c() : BlueBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && _loc2_)
            {
            }
            addr51:
            _loc1_.horizontalAlign = "center";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.paddingTop = 3;
               if(_loc3_ && _loc2_)
               {
               }
               addr95:
               _loc1_.document = this;
               §§goto(addr98);
            }
            _loc1_.mxmlContent = [this._CityTreasuryInternalPackSkin_LocaLabel5_i()];
            if(_loc2_)
            {
               §§goto(addr85);
            }
            §§goto(addr95);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
            }
            addr85:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            addr98:
            return _loc1_;
         }
         §§goto(addr51);
      }
      
      private function _CityTreasuryInternalPackSkin_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "InfoBarStyle";
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 95;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr59);
               }
            }
            _loc1_.id = "listHeaderLabel";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr59);
                  }
               }
            }
            §§goto(addr74);
         }
         this.listHeaderLabel = _loc1_;
         if(_loc3_)
         {
            addr74:
            BindingManager.executeBindings(this,"listHeaderLabel",this.listHeaderLabel);
            §§goto(addr59);
         }
         addr59:
         _loc1_.document = this;
         if(_loc3_ || Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _CityTreasuryInternalPackSkin_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 550;
            if(_loc3_)
            {
               _loc1_.height = 90;
               if(_loc3_)
               {
                  _loc1_.itemRenderer = this._CityTreasuryInternalPackSkin_ClassFactory1_c();
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr96:
                  this.packList = _loc1_;
                  if(!_loc2_)
                  {
                     BindingManager.executeBindings(this,"packList",this.packList);
                  }
                  §§goto(addr107);
               }
            }
         }
         _loc1_.setStyle("skinClass",CityTreasuryInternalPackListSkin);
         if(_loc3_ || Boolean(this))
         {
            _loc1_.id = "packList";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  addr107:
                  return _loc1_;
               }
            }
         }
         §§goto(addr96);
      }
      
      private function _CityTreasuryInternalPackSkin_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_)
         {
            _loc1_.generator = CityTreasuryPackItemRenderer;
         }
         return _loc1_;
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._693351384bigItemBg = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigItemBg",_loc2_,param1));
            }
         }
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigItemGroup",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1138409996bigItemGroup = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get blueHeaderGroup() : Group
      {
         return this._1664307000blueHeaderGroup;
      }
      
      public function set blueHeaderGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1664307000blueHeaderGroup;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blueHeaderGroup",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._1664307000blueHeaderGroup = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr54);
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerLabel() : LocaLabel
      {
         return this._1166031975headerLabel;
      }
      
      public function set headerLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1166031975headerLabel;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerLabel",_loc2_,param1));
            }
            §§goto(addr77);
         }
         this._1166031975headerLabel = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr69);
               }
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemInfoGroup() : VGroup
      {
         return this._784021346itemInfoGroup;
      }
      
      public function set itemInfoGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._784021346itemInfoGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this._784021346itemInfoGroup = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemInfoGroup",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get listHeaderLabel() : LocaLabel
      {
         return this._691190551listHeaderLabel;
      }
      
      public function set listHeaderLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._691190551listHeaderLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._691190551listHeaderLabel = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"listHeaderLabel",_loc2_,param1));
         addr73:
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainText",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._8439162mainText = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr73:
            return;
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get oldPriceLabel() : LocaLabel
      {
         return this._241268558oldPriceLabel;
      }
      
      public function set oldPriceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._241268558oldPriceLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr55:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"oldPriceLabel",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._241268558oldPriceLabel = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         §§goto(addr55);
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"packGfx",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._807087456packGfx = param1;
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
      public function get packIconGfx() : BriskImageDynaLib
      {
         return this._979153895packIconGfx;
      }
      
      public function set packIconGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._979153895packIconGfx;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._979153895packIconGfx = param1;
                  if(_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"packIconGfx",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get packList() : List
      {
         return this._750244439packList;
      }
      
      public function set packList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._750244439packList;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._750244439packList = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"packList",_loc2_,param1));
               }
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
      
      [Bindable(event="propertyChange")]
      public function get priceLabel() : LocaLabel
      {
         return this._1481293013priceLabel;
      }
      
      public function set priceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1481293013priceLabel;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1481293013priceLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceLabel",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get priceLine() : Rect
      {
         return this._2125985571priceLine;
      }
      
      public function set priceLine(param1:Rect) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2125985571priceLine;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._2125985571priceLine = param1;
                  if(!_loc3_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceLine",_loc2_,param1));
         addr63:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1082037139purchaseButton = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"purchaseButton",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr55);
            }
         }
         addr63:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || Boolean(_loc2_))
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr62:
      }
   }
}

