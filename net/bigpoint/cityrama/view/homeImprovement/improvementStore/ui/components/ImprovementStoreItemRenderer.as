package net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementStoreListVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ImprovementStoreItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _1194063234iconBG:BriskImageDynaLib;
      
      private var _1638757991iconNew:BriskImageDynaLib;
      
      private var _1643236957iconSparkle:BriskImageDynaLib;
      
      private var _1177184812itemIcon:BriskImageDynaLib;
      
      private var _283910695masterBG:BriskImageDynaLib;
      
      private var _315061426priceBG:BriskImageDynaLib;
      
      private var _2126080670priceIcon:BriskImageDynaLib;
      
      private var _1481293013priceLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ImprovementStoreListVo;
      
      private var _dirty:Boolean;
      
      private var _currentState:String = "normal";
      
      public function ImprovementStoreItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.minWidth = 78;
                  if(_loc1_)
                  {
                     this.minHeight = 72;
                     if(_loc1_)
                     {
                        this.autoDrawBackground = false;
                        if(_loc1_)
                        {
                           this.mxmlContent = [this._ImprovementStoreItemRenderer_BriskImageDynaLib1_i(),this._ImprovementStoreItemRenderer_BriskImageDynaLib2_i(),this._ImprovementStoreItemRenderer_BriskImageDynaLib3_i(),this._ImprovementStoreItemRenderer_BriskImageDynaLib4_i(),this._ImprovementStoreItemRenderer_BriskImageDynaLib5_i(),this._ImprovementStoreItemRenderer_VGroup1_c()];
                           if(_loc2_)
                           {
                           }
                        }
                        this.addEventListener("creationComplete",this.___ImprovementStoreItemRenderer_ItemRenderer1_creationComplete);
                        addr75:
                        if(_loc2_)
                        {
                        }
                     }
                     this.addEventListener("rollOver",this.___ImprovementStoreItemRenderer_ItemRenderer1_rollOver);
                     if(!_loc2_)
                     {
                        addr96:
                        this.addEventListener("rollOut",this.___ImprovementStoreItemRenderer_ItemRenderer1_rollOut);
                        if(_loc1_ || Boolean(this))
                        {
                        }
                     }
                     states = [new State({
                        "name":"normal",
                        "overrides":[]
                     }),new State({
                        "name":"selected",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"masterBG",
                           "name":"dynaBmpSourceName",
                           "value":"item_master_bg_green"
                        })]
                     }),new State({
                        "name":"overAndSelected",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"masterBG",
                           "name":"dynaBmpSourceName",
                           "value":"item_master_bg_green"
                        })]
                     }),new State({
                        "name":"over",
                        "overrides":[new SetProperty().initializeFromObject({
                           "target":"masterBG",
                           "name":"dynaBmpSourceName",
                           "value":"item_master_bg_green"
                        })]
                     })];
                  }
               }
            }
            this.currentState = "normal";
            if(_loc1_ || _loc2_)
            {
               §§goto(addr75);
            }
            §§goto(addr96);
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && Boolean(this)))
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
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.autoDrawBackground = false;
         }
      }
      
      override public function set selected(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            if(param1)
            {
               if(_loc2_)
               {
                  §§push(this.getCurrentRendererState());
                  if(_loc2_)
                  {
                     §§push("over");
                     if(_loc2_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc2_ || Boolean(this))
                           {
                              this._currentState = "overAndSelected";
                              if(_loc2_)
                              {
                                 addr82:
                              }
                              addr117:
                              super.selected = param1;
                           }
                        }
                        else
                        {
                           §§push(this.getCurrentRendererState());
                           if(_loc2_)
                           {
                              §§push("normal");
                              if(_loc3_ && param1)
                              {
                              }
                           }
                           addr86:
                           if(§§pop() == §§pop())
                           {
                              if(!(_loc3_ && param1))
                              {
                                 this._currentState = "over";
                                 if(_loc2_ || _loc2_)
                                 {
                                 }
                                 §§goto(addr117);
                              }
                           }
                           else
                           {
                              this._currentState = "normal";
                              if(!_loc3_)
                              {
                                 §§goto(addr117);
                              }
                           }
                        }
                        return;
                     }
                     if(§§pop() == §§pop())
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr82);
                  }
               }
               this._currentState = "selected";
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr82);
               }
               §§goto(addr117);
            }
            else
            {
               §§push(this.getCurrentRendererState());
            }
            §§goto(addr86);
            §§push("overAndSelected");
         }
         §§goto(addr117);
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.data = param1;
            if(_loc3_ || Boolean(param1))
            {
               if(!RandomUtilities.isEqual(this._data,param1))
               {
                  if(!_loc2_)
                  {
                     this._dirty = true;
                     if(!(_loc2_ && Boolean(param1)))
                     {
                        this._data = ImprovementStoreListVo(param1);
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
            }
            invalidateProperties();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(Boolean(this._data));
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr42);
            }
            §§pop();
            if(_loc2_ || _loc2_)
            {
               §§push(this._dirty);
               if(!_loc3_)
               {
                  §§goto(addr41);
               }
               §§goto(addr42);
            }
            §§goto(addr45);
         }
         this.priceLabel.text = this._data.priceText;
         if(_loc2_ || Boolean(this))
         {
            addr42:
            if(§§pop())
            {
               if(_loc3_)
               {
               }
               addr41:
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(_loc2_)
               {
                  addr45:
                  this._dirty = false;
                  if(_loc2_)
                  {
                     this.iconSparkle.visible = this.iconSparkle.includeInLayout = this._data.showSparkle;
                     if(_loc3_)
                     {
                     }
                     this.itemIcon.briskDynaVo = this._data.itemGfx;
                     §§goto(addr88);
                  }
                  this.iconBG.briskDynaVo = this._data.backgroundGfx;
                  if(_loc2_)
                  {
                     this.priceIcon.briskDynaVo = this._data.miniIconGfx;
                     if(!_loc3_)
                     {
                        §§goto(addr88);
                     }
                  }
               }
            }
            super.commitProperties();
            §§goto(addr88);
         }
         addr88:
         if(_loc3_ && _loc3_)
         {
         }
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,UIInfolayerDispatcherEvent.CALLER_TYPE_IMPROVEMENT_BOOSTER,this._data.configId));
            if(_loc2_)
            {
               this.setCurrentState("over",false);
            }
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(!selected)
            {
               if(_loc3_)
               {
                  this.setCurrentState("normal",false);
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER));
         }
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            this._currentState = param1;
            if(_loc4_ || param2)
            {
            }
            §§goto(addr42);
         }
         super.setCurrentState(param1,param2);
         addr42:
      }
      
      override protected function getCurrentRendererState() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this._currentState);
            if(!_loc1_)
            {
               if(§§pop() != "")
               {
                  if(_loc2_)
                  {
                     return this._currentState;
                  }
               }
            }
         }
         return super.getCurrentRendererState();
      }
      
      override public function get measuredWidth() : Number
      {
         return this.minWidth;
      }
      
      override public function get measuredHeight() : Number
      {
         return this.minHeight;
      }
      
      private function _ImprovementStoreItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "item_master_bg_normal";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.top = 3;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr100);
                  }
                  addr79:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr94);
               }
            }
            §§goto(addr89);
         }
         _loc1_.id = "masterBG";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr79);
               }
            }
            addr89:
            this.masterBG = _loc1_;
            if(!_loc2_)
            {
               addr94:
               BindingManager.executeBindings(this,"masterBG",this.masterBG);
               §§goto(addr100);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _ImprovementStoreItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "item_amount_bg";
               if(_loc2_)
               {
                  _loc1_.top = 66;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr88);
               }
               addr46:
               _loc1_.id = "priceBG";
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr88);
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr88);
            }
            this.priceBG = _loc1_;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr88);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_)
         {
            §§goto(addr46);
         }
         addr88:
         BindingManager.executeBindings(this,"priceBG",this.priceBG);
         return _loc1_;
      }
      
      private function _ImprovementStoreItemRenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.top = 6;
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr90);
               }
               _loc1_.id = "iconBG";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr84:
                     BindingManager.executeBindings(this,"iconBG",this.iconBG);
                  }
                  addr79:
                  this.iconBG = _loc1_;
                  if(!_loc2_)
                  {
                     §§goto(addr84);
                  }
               }
               addr90:
               return _loc1_;
            }
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr79);
         }
         §§goto(addr84);
      }
      
      private function _ImprovementStoreItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "improvement_shop_sparkle";
               if(_loc3_)
               {
               }
               §§goto(addr68);
            }
            addr56:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr68);
               }
            }
            §§goto(addr78);
         }
         _loc1_.top = 0;
         if(!_loc3_)
         {
            _loc1_.left = 5;
            if(!_loc3_)
            {
               _loc1_.id = "iconSparkle";
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
            §§goto(addr56);
         }
         addr68:
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(this)))
         {
            addr78:
            this.iconSparkle = _loc1_;
            if(!_loc3_)
            {
               BindingManager.executeBindings(this,"iconSparkle",this.iconSparkle);
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreItemRenderer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "new_icon";
               if(!_loc2_)
               {
                  _loc1_.width = 24;
                  if(_loc3_)
                  {
                  }
               }
               addr57:
               _loc1_.left = 5;
               if(!(_loc2_ && _loc3_))
               {
                  addr67:
                  _loc1_.visible = false;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc3_)
                     {
                        _loc1_.id = "iconNew";
                        if(_loc3_)
                        {
                        }
                        §§goto(addr114);
                     }
                     addr104:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr114);
                  }
                  §§goto(addr109);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr104);
               }
            }
            addr109:
            this.iconNew = _loc1_;
            if(_loc3_)
            {
               §§goto(addr114);
            }
            addr114:
            BindingManager.executeBindings(this,"iconNew",this.iconNew);
            return _loc1_;
         }
         _loc1_.height = 24;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr57);
         }
         §§goto(addr67);
      }
      
      private function _ImprovementStoreItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.gap = 1;
            if(_loc2_)
            {
            }
            §§goto(addr91);
         }
         _loc1_.top = 8;
         if(!_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr91);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._ImprovementStoreItemRenderer_VGroup2_c(),this._ImprovementStoreItemRenderer_HGroup1_c()];
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr91);
         }
         _loc1_.document = this;
         addr91:
         return _loc1_;
      }
      
      private function _ImprovementStoreItemRenderer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.height = 60;
            if(_loc3_)
            {
            }
            §§goto(addr83);
         }
         _loc1_.width = 64;
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._ImprovementStoreItemRenderer_BriskImageDynaLib6_i()];
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         addr83:
         return _loc1_;
      }
      
      private function _ImprovementStoreItemRenderer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_improvementStore";
            if(_loc2_ || _loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.id = "itemIcon";
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     §§goto(addr99);
                  }
                  §§goto(addr93);
               }
               §§goto(addr83);
            }
         }
         _loc1_.document = this;
         if(_loc2_ || _loc3_)
         {
            addr83:
            this.itemIcon = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr93:
               BindingManager.executeBindings(this,"itemIcon",this.itemIcon);
            }
            §§goto(addr99);
         }
         addr99:
         return _loc1_;
      }
      
      private function _ImprovementStoreItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.gap = 0;
                  if(_loc3_)
                  {
                     _loc1_.mxmlContent = [this._ImprovementStoreItemRenderer_LocaLabel1_i(),this._ImprovementStoreItemRenderer_BriskImageDynaLib7_i()];
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr81);
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _ImprovementStoreItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.maxWidth = 52;
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc3_)
               {
               }
               §§goto(addr106);
            }
            §§goto(addr90);
         }
         _loc1_.styleName = "improvementStorePrice";
         if(_loc3_ || _loc2_)
         {
            _loc1_.setStyle("paddingTop",5);
            if(_loc3_ || Boolean(this))
            {
               _loc1_.id = "priceLabel";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr90);
               }
               §§goto(addr100);
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               addr90:
               this.priceLabel = _loc1_;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr100:
                  BindingManager.executeBindings(this,"priceLabel",this.priceLabel);
               }
               §§goto(addr106);
            }
            §§goto(addr100);
         }
         addr106:
         return _loc1_;
      }
      
      private function _ImprovementStoreItemRenderer_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "improvement_shop_mm";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "priceIcon";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr61);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr61);
            }
         }
         this.priceIcon = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            BindingManager.executeBindings(this,"priceIcon",this.priceIcon);
         }
         addr61:
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
         }
         return _loc1_;
      }
      
      public function ___ImprovementStoreItemRenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      public function ___ImprovementStoreItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.rollOverHandler(param1);
         }
      }
      
      public function ___ImprovementStoreItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.rollOutHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get iconBG() : BriskImageDynaLib
      {
         return this._1194063234iconBG;
      }
      
      public function set iconBG(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1194063234iconBG;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1194063234iconBG = param1;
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
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconBG",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get iconNew() : BriskImageDynaLib
      {
         return this._1638757991iconNew;
      }
      
      public function set iconNew(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1638757991iconNew;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr68);
         }
         this._1638757991iconNew = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconNew",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get iconSparkle() : BriskImageDynaLib
      {
         return this._1643236957iconSparkle;
      }
      
      public function set iconSparkle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1643236957iconSparkle;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1643236957iconSparkle = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconSparkle",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemIcon() : BriskImageDynaLib
      {
         return this._1177184812itemIcon;
      }
      
      public function set itemIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1177184812itemIcon;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1177184812itemIcon = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemIcon",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get masterBG() : BriskImageDynaLib
      {
         return this._283910695masterBG;
      }
      
      public function set masterBG(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._283910695masterBG;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._283910695masterBG = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masterBG",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get priceBG() : BriskImageDynaLib
      {
         return this._315061426priceBG;
      }
      
      public function set priceBG(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._315061426priceBG;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._315061426priceBG = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceBG",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get priceIcon() : BriskImageDynaLib
      {
         return this._2126080670priceIcon;
      }
      
      public function set priceIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2126080670priceIcon;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._2126080670priceIcon = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceIcon",_loc2_,param1));
            }
         }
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1481293013priceLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceLabel",_loc2_,param1));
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
   }
}

