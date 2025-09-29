package net.bigpoint.cityrama.view.mastery.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.ItemClickEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.mastery.MasteryBonusTraitGroupVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class MasteryTraitItemRenderer extends ItemRenderer
   {
      public static const TRAIT_SELECTED:String = "TRAIT_SELECTED";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         TRAIT_SELECTED = "TRAIT_SELECTED";
      }
      
      private var _1402774487chooseButton:MultistateButton;
      
      private var _778749455flavour:LocaLabel;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var _3575610type:LocaLabel;
      
      private var _2025208835valueLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:MasteryBonusTraitGroupVo;
      
      private var _dataDirty:Boolean;
      
      public function MasteryTraitItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_ && Boolean(this))
               {
               }
               addr70:
               this.maxHeight = 280;
               if(_loc1_ || Boolean(this))
               {
                  this.autoDrawBackground = false;
                  if(_loc1_ || _loc2_)
                  {
                     this.mxmlContent = [this._MasteryTraitItemRenderer_VGroup1_c()];
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr109);
               }
            }
            this.width = 200;
            if(!_loc2_)
            {
               this.maxWidth = 200;
               if(!(_loc2_ && _loc2_))
               {
                  this.height = 280;
                  if(_loc1_ || _loc1_)
                  {
                  }
               }
               §§goto(addr109);
            }
            §§goto(addr70);
         }
         this.addEventListener("creationComplete",this.___MasteryTraitItemRenderer_ItemRenderer1_creationComplete);
         addr109:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && _loc2_))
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
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.chooseButton.label = LocaUtils.getString("rcl.booklayer.masterycomplete","rcl.booklayer.masterycomplete.button.capital");
         }
      }
      
      private function choseClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            dispatchEvent(new ItemClickEvent(TRAIT_SELECTED,true,false,null,itemIndex));
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super.data = param1;
            if(_loc3_)
            {
               if(!RandomUtilities.isEqual(param1,this._data))
               {
                  if(!_loc2_)
                  {
                     this._data = param1 as MasteryBonusTraitGroupVo;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr67);
            }
            this._dataDirty = true;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr67);
         }
         invalidateProperties();
         addr67:
      }
      
      override protected function commitProperties() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:* = null;
         var _loc2_:* = 0;
         var _loc3_:* = null;
         if(!(_loc4_ && Boolean(this)))
         {
            super.commitProperties();
            if(_loc5_)
            {
            }
            addr190:
            addr191:
            addr189:
            if(_loc2_ < 10)
            {
               if(_loc5_ || Boolean(this))
               {
                  addr241:
                  §§push(_loc3_);
                  if(_loc5_)
                  {
                     addr239:
                     §§push(" ");
                     if(!_loc4_)
                     {
                        §§push(§§pop() + §§pop());
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           addr213:
                           _loc3_ = §§pop();
                           if(_loc5_ || Boolean(this))
                           {
                           }
                        }
                        addr240:
                        §§push(§§pop());
                     }
                     §§goto(addr240);
                     §§push(§§pop() + §§pop());
                  }
                  _loc3_ = §§pop();
                  if(_loc5_)
                  {
                     this.valueLabel.text = _loc3_;
                  }
               }
               §§goto(addr248);
            }
            §§push(_loc3_);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr239);
               §§push(_loc2_ + "%");
            }
            §§goto(addr241);
         }
         if(this._dataDirty)
         {
            if(!_loc4_)
            {
               this._dataDirty = false;
               if(_loc5_)
               {
                  this.icon.dynaBmpSourceName = this._data.gfxId;
                  if(!_loc4_)
                  {
                     §§push(this._data.locaId);
                     if(!_loc4_)
                     {
                        §§push(§§pop());
                        if(_loc5_)
                        {
                        }
                        §§goto(addr241);
                     }
                     _loc1_ = §§pop();
                     if(_loc5_)
                     {
                        §§push(this.type);
                        §§push(LocaUtils);
                        §§push("rcl.booklayer.masterycomplete");
                        §§push("rcl.booklayer.masterycomplete.name.");
                        if(_loc5_)
                        {
                           §§push(§§pop() + _loc1_);
                        }
                        §§pop().text = §§pop().getString(§§pop(),§§pop());
                        if(!(_loc4_ && Boolean(_loc3_)))
                        {
                           §§push(this.flavour);
                           §§push(LocaUtils);
                           §§push("rcl.booklayer.masterycomplete");
                           §§push("rcl.booklayer.masterycomplete.flavour.");
                           if(_loc5_)
                           {
                              §§push(§§pop() + _loc1_);
                           }
                           §§pop().text = §§pop().getString(§§pop(),§§pop());
                           if(_loc5_ || Boolean(_loc1_))
                           {
                           }
                           addr175:
                           §§push(int(Math.abs(_loc2_)));
                           if(!_loc4_)
                           {
                              addr181:
                              _loc2_ = §§pop();
                              if(_loc4_ && Boolean(_loc1_))
                              {
                              }
                           }
                           §§goto(addr190);
                           addr163:
                        }
                     }
                     §§goto(addr241);
                  }
               }
               §§push(int(Math.ceil(this._data.value * 100)));
               if(_loc5_ || Boolean(this))
               {
                  _loc2_ = §§pop();
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     §§push(_loc2_);
                     if(_loc4_)
                     {
                     }
                     §§goto(addr181);
                  }
                  §§goto(addr241);
               }
               §§push(0);
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  if(§§pop() >= §§pop())
                  {
                     if(!(_loc4_ && Boolean(_loc1_)))
                     {
                        §§push("+ ");
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           _loc3_ = §§pop();
                           if(_loc4_ && Boolean(_loc1_))
                           {
                           }
                           §§goto(addr190);
                        }
                        §§goto(addr213);
                     }
                     §§goto(addr163);
                  }
                  else
                  {
                     §§push("- ");
                     if(!(_loc4_ && Boolean(_loc1_)))
                     {
                        _loc3_ = §§pop();
                        if(_loc5_)
                        {
                           §§goto(addr175);
                        }
                        §§goto(addr241);
                     }
                  }
                  §§goto(addr240);
               }
               §§goto(addr191);
            }
            §§goto(addr189);
         }
         addr248:
      }
      
      private function _MasteryTraitItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.gap = 0;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._MasteryTraitItemRenderer_Group1_c(),this._MasteryTraitItemRenderer_MultistateButton1_i()];
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr80);
               }
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr77:
               _loc1_.document = this;
               §§goto(addr80);
            }
         }
         addr80:
         return _loc1_;
      }
      
      private function _MasteryTraitItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.mxmlContent = [this._MasteryTraitItemRenderer_BriskImageDynaLib1_c(),this._MasteryTraitItemRenderer_VGroup2_c()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr63);
               }
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _MasteryTraitItemRenderer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_masterySelectionPopup";
            if(_loc2_)
            {
            }
            §§goto(addr37);
         }
         _loc1_.dynaBmpSourceName = "mastery_trait_background";
         if(!_loc2_)
         {
            §§goto(addr37);
         }
         addr37:
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _MasteryTraitItemRenderer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.left = 5;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.gap = 0;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._MasteryTraitItemRenderer_HGroup1_c(),this._MasteryTraitItemRenderer_VGroup3_c(),this._MasteryTraitItemRenderer_VGroup4_c(),this._MasteryTraitItemRenderer_VGroup5_c()];
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr84);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr84);
            }
         }
         _loc1_.document = this;
         addr84:
         return _loc1_;
      }
      
      private function _MasteryTraitItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr86);
         }
         _loc1_.height = 166;
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._MasteryTraitItemRenderer_BriskImageDynaLib2_i()];
                  if(_loc3_ || _loc2_)
                  {
                     addr86:
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           addr91:
                           _loc1_.document = this;
                        }
                     }
                     return _loc1_;
                  }
               }
            }
         }
         §§goto(addr91);
      }
      
      private function _MasteryTraitItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_masterySelectionPopup";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "icon";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr64:
                  this.icon = _loc1_;
                  if(_loc3_)
                  {
                     BindingManager.executeBindings(this,"icon",this.icon);
                  }
               }
            }
            §§goto(addr75);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr64);
         }
         addr75:
         return _loc1_;
      }
      
      private function _MasteryTraitItemRenderer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.height = 28;
            if(_loc3_)
            {
            }
            §§goto(addr51);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._MasteryTraitItemRenderer_LocaLabel1_i()];
            if(_loc3_)
            {
               §§goto(addr51);
            }
            §§goto(addr61);
         }
         addr51:
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               addr61:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _MasteryTraitItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.width = 180;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.maxWidth = 180;
               if(_loc2_)
               {
                  _loc1_.styleName = "elevenWhiteCenter";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr71);
               }
               _loc1_.id = "type";
               if(_loc2_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        §§goto(addr71);
                     }
                  }
               }
            }
            this.type = _loc1_;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr71);
         }
         BindingManager.executeBindings(this,"type",this.type);
         addr71:
         _loc1_.document = this;
         if(_loc3_ && Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _MasteryTraitItemRenderer_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.height = 42;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._MasteryTraitItemRenderer_LocaLabel2_i()];
                  if(_loc2_)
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
            §§goto(addr63);
         }
         _loc1_.document = this;
         addr63:
         return _loc1_;
      }
      
      private function _MasteryTraitItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.width = 180;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.maxWidth = 180;
               if(_loc2_)
               {
                  _loc1_.styleName = "improvementStoreDescription";
                  if(!_loc3_)
                  {
                     _loc1_.id = "flavour";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     addr83:
                     this.flavour = _loc1_;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr94);
                  }
               }
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr83);
         }
         addr88:
         BindingManager.executeBindings(this,"flavour",this.flavour);
         addr94:
         return _loc1_;
      }
      
      private function _MasteryTraitItemRenderer_VGroup5_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.height = 35;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr65);
            }
         }
         _loc1_.mxmlContent = [this._MasteryTraitItemRenderer_LocaLabel3_i()];
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr65);
         }
         addr65:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _MasteryTraitItemRenderer_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.width = 180;
            if(_loc3_)
            {
               _loc1_.maxWidth = 180;
               if(!_loc2_)
               {
                  _loc1_.styleName = "masteryTraitValue";
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.id = "valueLabel";
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr79);
               }
               addr74:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr79);
               }
               §§goto(addr84);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr74);
            }
         }
         addr79:
         this.valueLabel = _loc1_;
         if(_loc3_)
         {
            addr84:
            BindingManager.executeBindings(this,"valueLabel",this.valueLabel);
         }
         return _loc1_;
      }
      
      private function _MasteryTraitItemRenderer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.label = "DEV: CHOOSE";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.width = 178;
               if(!_loc3_)
               {
                  _loc1_.addEventListener("click",this.__chooseButton_click);
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               _loc1_.id = "chooseButton";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr101);
               }
            }
         }
         this.chooseButton = _loc1_;
         if(_loc2_ || _loc3_)
         {
            BindingManager.executeBindings(this,"chooseButton",this.chooseButton);
         }
         addr101:
         return _loc1_;
      }
      
      public function __chooseButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.choseClickHandler(param1);
         }
      }
      
      public function ___MasteryTraitItemRenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get chooseButton() : MultistateButton
      {
         return this._1402774487chooseButton;
      }
      
      public function set chooseButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1402774487chooseButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1402774487chooseButton = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"chooseButton",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavour() : LocaLabel
      {
         return this._778749455flavour;
      }
      
      public function set flavour(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._778749455flavour;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._778749455flavour = param1;
                  if(_loc3_)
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavour",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3226745icon;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._3226745icon = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get type() : LocaLabel
      {
         return this._3575610type;
      }
      
      public function set type(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3575610type;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._3575610type = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"type",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get valueLabel() : LocaLabel
      {
         return this._2025208835valueLabel;
      }
      
      public function set valueLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2025208835valueLabel;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._2025208835valueLabel = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"valueLabel",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
      }
   }
}

