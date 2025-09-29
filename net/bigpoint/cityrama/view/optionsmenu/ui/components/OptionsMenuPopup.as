package net.bigpoint.cityrama.view.optionsmenu.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.detailViews.vo.OptionsDetailViewVo;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DebossedBackgroundComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.optionsmenu.ui.skins.VerticalBgScrollListSkin;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class OptionsMenuPopup extends PaperPopupWindow
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         _skinParts = {
            "moveArea":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "backButton":false,
            "tabBar":false,
            "sideMenu":false,
            "titleDisplay":false
         };
      }
      
      private var _531548239accountOptions:LocaLabel;
      
      private var _1623437438accountOptionsText:LocaLabel;
      
      private var _39840213editAccountButton:MultistateButton;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _1383014836gameOptions:LocaLabel;
      
      private var _341169060optionsList:List;
      
      private var _750240179scrollShadow:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:OptionsDetailViewVo;
      
      public function OptionsMenuPopup()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(!(_loc1_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.showBackButton = false;
                  if(_loc1_ && _loc1_)
                  {
                  }
                  §§goto(addr91);
               }
               this.width = 785;
               if(_loc2_)
               {
               }
            }
            this.height = 430;
            if(_loc2_)
            {
               this.styleName = "optionsPopupWindow";
               if(_loc1_)
               {
               }
            }
            §§goto(addr91);
         }
         this.mxmlContentFactory = new DeferredInstanceFromFunction(this._OptionsMenuPopup_Array1_c);
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr91);
         }
         addr91:
         this.addEventListener("creationComplete",this.___OptionsMenuPopup_PaperPopupWindow1_creationComplete);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
                  {
                     return;
                  }
               }
               §§goto(addr49);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr49:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            title = LocaUtils.getString("rcl.optionslayer.paperPopup","rcl.optionslayer.paperPopup.title");
            if(!_loc1_)
            {
               this.flavorText.text = LocaUtils.getString("rcl.optionslayer.paperPopup","rcl.optionslayer.paperPopup.flavorText");
               if(_loc2_)
               {
                  this.gameOptions.text = LocaUtils.getString("rcl.optionslayer.paperPopup","rcl.optionslayer.paperPopup.gameOptions");
                  if(_loc2_)
                  {
                  }
                  addr79:
                  this.editAccountButton.label = LocaUtils.getString("rcl.optionslayer.paperPopup","rcl.optionslayer.paperPopup.accountOptionsButton");
               }
            }
            §§goto(addr86);
         }
         this.accountOptions.text = LocaUtils.getString("rcl.optionslayer.paperPopup","rcl.optionslayer.paperPopup.accountOptions");
         if(!(_loc1_ && _loc1_))
         {
            this.accountOptionsText.text = LocaUtils.getString("rcl.optionslayer.paperPopup","rcl.optionslayer.paperPopup.accountOptionsText");
            if(!_loc1_)
            {
               §§goto(addr79);
            }
         }
         addr86:
      }
      
      public function set data(param1:OptionsDetailViewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1)
            {
               if(_loc3_ || _loc2_)
               {
               }
               addr37:
               invalidateProperties();
            }
            §§goto(addr39);
         }
         this._data = param1;
         if(_loc3_)
         {
            §§goto(addr37);
         }
         addr39:
      }
      
      public function get data() : OptionsDetailViewVo
      {
         return this._data;
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.commitProperties();
            if(!(_loc2_ && _loc1_))
            {
               if(this._data)
               {
                  if(_loc1_ || _loc1_)
                  {
                  }
               }
               §§goto(addr72);
            }
            §§goto(addr63);
         }
         this.optionsList.dataProvider = new ArrayCollection(this._data.optionsList);
         if(!_loc2_)
         {
            addr63:
            §§push(this.editAccountButton);
            §§push(this._data.isSsoUser);
            if(!_loc2_)
            {
               §§push(!§§pop());
            }
            §§pop().enabled = §§pop();
            §§goto(addr72);
         }
         addr72:
      }
      
      private function handleEditAccountClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            dispatchEvent(new Event(OptionsItemRenderer.EVENT_EDIT_ACCOUNT));
         }
      }
      
      private function _OptionsMenuPopup_Array1_c() : Array
      {
         return [this._OptionsMenuPopup_VGroup1_c()];
      }
      
      private function _OptionsMenuPopup_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 340;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.bottom = 0;
                  if(_loc2_)
                  {
                  }
                  addr79:
                  _loc1_.mxmlContent = [this._OptionsMenuPopup_LocaLabel1_i(),this._OptionsMenuPopup_VGroup2_c()];
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr101);
               }
               §§goto(addr98);
            }
            _loc1_.gap = 18;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr98);
               }
               §§goto(addr79);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr98:
               _loc1_.document = this;
               addr101:
               return _loc1_;
            }
         }
         §§goto(addr79);
      }
      
      private function _OptionsMenuPopup_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.width = 700;
            if(!_loc2_)
            {
               _loc1_.height = 25;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.styleName = "flavorText";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "flavorText";
                     if(_loc2_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr89);
         }
         this.flavorText = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr89);
         }
         addr89:
         BindingManager.executeBindings(this,"flavorText",this.flavorText);
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._OptionsMenuPopup_HGroup1_c()];
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         addr79:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr56);
         }
         _loc1_.height = 280;
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc3_)
            {
               addr56:
               _loc1_.verticalAlign = "middle";
               if(!_loc3_)
               {
                  _loc1_.gap = 5;
                  if(!_loc3_)
                  {
                     addr73:
                     _loc1_.top = 18;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
               _loc1_.mxmlContent = [this._OptionsMenuPopup_Group1_c(),this._OptionsMenuPopup_Group5_c()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr92:
                        _loc1_.document = this;
                     }
                  }
               }
               addr95:
               return _loc1_;
            }
            §§goto(addr92);
         }
         §§goto(addr73);
      }
      
      private function _OptionsMenuPopup_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.width = 355;
            if(_loc2_ || _loc2_)
            {
            }
            addr76:
            _loc1_.document = this;
            §§goto(addr79);
         }
         _loc1_.height = 300;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._OptionsMenuPopup_DebossedBackgroundComponent1_c(),this._OptionsMenuPopup_Group2_c(),this._OptionsMenuPopup_Group4_c(),this._OptionsMenuPopup_BriskImageDynaLib1_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _OptionsMenuPopup_DebossedBackgroundComponent1_c() : DebossedBackgroundComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DebossedBackgroundComponent = new DebossedBackgroundComponent();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr66);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr73);
         }
         _loc1_.height = 55;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._OptionsMenuPopup_HGroup2_c(),this._OptionsMenuPopup_HGroup3_c()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr73);
                  }
               }
            }
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_)
                     {
                     }
                     addr81:
                     _loc1_.document = this;
                  }
                  §§goto(addr84);
               }
            }
            _loc1_.mxmlContent = [this._OptionsMenuPopup_BlueBarComponent1_c()];
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr81);
            }
         }
         addr84:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(!_loc3_)
         {
            _loc1_.width = 340;
            if(_loc2_)
            {
            }
            §§goto(addr44);
         }
         _loc1_.height = 33;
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
         addr44:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.mxmlContent = [this._OptionsMenuPopup_Group3_c()];
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr93);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         addr93:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.height = 18;
            if(_loc3_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.mxmlContent = [this._OptionsMenuPopup_LocaLabel2_i()];
         if(!(_loc2_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr64:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(!_loc2_)
            {
               _loc1_.maxWidth = 500;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.styleName = "sixteenWhiteCenter";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.top = 4;
                     if(!_loc2_)
                     {
                        _loc1_.id = "gameOptions";
                        if(_loc2_)
                        {
                        }
                     }
                     addr84:
                     this.gameOptions = _loc1_;
                     if(_loc3_)
                     {
                        BindingManager.executeBindings(this,"gameOptions",this.gameOptions);
                     }
                  }
                  addr74:
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr84);
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr74);
                  }
               }
               §§goto(addr84);
            }
         }
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 270;
               if(!_loc2_)
               {
                  _loc1_.left = 12;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr79);
            }
            _loc1_.top = 48;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr66);
         }
         _loc1_.mxmlContent = [this._OptionsMenuPopup_List1_i()];
         if(_loc3_)
         {
            addr66:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  addr76:
                  _loc1_.document = this;
               }
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _OptionsMenuPopup_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || _loc3_)
         {
            _loc1_.itemRenderer = this._OptionsMenuPopup_ClassFactory1_c();
            if(_loc3_ || _loc2_)
            {
               _loc1_.useVirtualLayout = false;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     _loc1_.height = 247;
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.top = 2;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                        §§goto(addr141);
                     }
                  }
                  _loc1_.right = 4;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.setStyle("skinClass",VerticalBgScrollListSkin);
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr141);
               }
            }
            §§goto(addr109);
         }
         _loc1_.id = "optionsList";
         if(_loc3_ || _loc3_)
         {
            addr109:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr114:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr141);
               }
            }
            this.optionsList = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr141);
            }
            addr141:
            BindingManager.executeBindings(this,"optionsList",this.optionsList);
            return _loc1_;
         }
         §§goto(addr114);
      }
      
      private function _OptionsMenuPopup_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = OptionsItemRenderer;
         }
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "shadow_bottom";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                     _loc1_.bottom = 3;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr67);
               }
               _loc1_.left = 0;
               if(_loc3_)
               {
                  _loc1_.right = 2;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr67);
               }
               addr94:
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr67);
            }
            §§goto(addr104);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr94);
            }
            §§goto(addr109);
         }
         addr104:
         this.scrollShadow = _loc1_;
         if(_loc3_)
         {
            addr109:
            BindingManager.executeBindings(this,"scrollShadow",this.scrollShadow);
         }
         addr67:
         _loc1_.id = "scrollShadow";
         if(_loc3_ || Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 355;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.height = 300;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._OptionsMenuPopup_DebossedBackgroundComponent2_c(),this._OptionsMenuPopup_Group6_c(),this._OptionsMenuPopup_VGroup3_c()];
                  if(!(_loc3_ && Boolean(_loc1_)))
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
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_DebossedBackgroundComponent2_c() : DebossedBackgroundComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DebossedBackgroundComponent = new DebossedBackgroundComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr44);
         }
         _loc1_.document = this;
         addr44:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 55;
               if(_loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._OptionsMenuPopup_HGroup4_c(),this._OptionsMenuPopup_HGroup5_c()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr66);
            }
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._OptionsMenuPopup_BlueBarComponent2_c()];
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr91:
                  _loc1_.document = this;
               }
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr91);
            }
         }
         addr94:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_BlueBarComponent2_c() : BlueBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 340;
            if(!_loc3_)
            {
               _loc1_.height = 33;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr61);
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr58:
               _loc1_.document = this;
               §§goto(addr61);
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr70:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr80:
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr83);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._OptionsMenuPopup_Group7_c()];
            if(!_loc3_)
            {
               §§goto(addr70);
            }
            §§goto(addr80);
         }
         addr83:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_Group7_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 18;
            if(_loc3_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.mxmlContent = [this._OptionsMenuPopup_LocaLabel3_i()];
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr63);
         }
         _loc1_.document = this;
         addr63:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.maxDisplayedLines = 1;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.styleName = "sixteenWhiteCenter";
                  if(_loc3_)
                  {
                     _loc1_.top = 4;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr99);
                  }
                  _loc1_.id = "accountOptions";
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               addr84:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr89:
                  this.accountOptions = _loc1_;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr99);
                  }
               }
               §§goto(addr99);
            }
            addr99:
            BindingManager.executeBindings(this,"accountOptions",this.accountOptions);
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      private function _OptionsMenuPopup_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.height = 200;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_)
                     {
                     }
                     addr97:
                     _loc1_.document = this;
                     §§goto(addr100);
                  }
                  §§goto(addr78);
               }
            }
            _loc1_.top = 55;
            if(_loc2_)
            {
               addr78:
               _loc1_.gap = 40;
               if(_loc2_)
               {
               }
               §§goto(addr100);
            }
         }
         _loc1_.mxmlContent = [this._OptionsMenuPopup_LocaLabel4_i(),this._OptionsMenuPopup_MultistateButton1_i()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr97);
      }
      
      private function _OptionsMenuPopup_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.width = 220;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.styleName = "optionsText";
               if(_loc3_)
               {
                  _loc1_.setStyle("textAlign","center");
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "accountOptionsText";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr96);
                  }
               }
               addr85:
               this.accountOptionsText = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr96);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr96);
               }
            }
            §§goto(addr85);
         }
         BindingManager.executeBindings(this,"accountOptionsText",this.accountOptionsText);
         addr96:
         return _loc1_;
      }
      
      private function _OptionsMenuPopup_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 210;
            if(_loc3_ || _loc2_)
            {
               _loc1_.addEventListener("click",this.__editAccountButton_click);
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.id = "editAccountButton";
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     addr86:
                     this.editAccountButton = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     §§goto(addr86);
                  }
               }
            }
            BindingManager.executeBindings(this,"editAccountButton",this.editAccountButton);
         }
         return _loc1_;
      }
      
      public function __editAccountButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.handleEditAccountClick();
         }
      }
      
      public function ___OptionsMenuPopup_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get accountOptions() : LocaLabel
      {
         return this._531548239accountOptions;
      }
      
      public function set accountOptions(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._531548239accountOptions;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._531548239accountOptions = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && Boolean(this)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"accountOptions",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get accountOptionsText() : LocaLabel
      {
         return this._1623437438accountOptionsText;
      }
      
      public function set accountOptionsText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1623437438accountOptionsText;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this._1623437438accountOptionsText = param1;
         if(_loc3_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"accountOptionsText",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get editAccountButton() : MultistateButton
      {
         return this._39840213editAccountButton;
      }
      
      public function set editAccountButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._39840213editAccountButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"editAccountButton",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._39840213editAccountButton = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1684755691flavorText;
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
         this._1684755691flavorText = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get gameOptions() : LocaLabel
      {
         return this._1383014836gameOptions;
      }
      
      public function set gameOptions(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1383014836gameOptions;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1383014836gameOptions = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gameOptions",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get optionsList() : List
      {
         return this._341169060optionsList;
      }
      
      public function set optionsList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._341169060optionsList;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._341169060optionsList = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"optionsList",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollShadow() : BriskImageDynaLib
      {
         return this._750240179scrollShadow;
      }
      
      public function set scrollShadow(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._750240179scrollShadow;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._750240179scrollShadow = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollShadow",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
   }
}

