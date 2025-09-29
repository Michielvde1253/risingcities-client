package net.bigpoint.cityrama.view.cityTreasury.ui.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryInternalPackItemVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class CityTreasuryPackItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _1194063234iconBG:BriskImageDynaLib;
      
      private var _1638757991iconNew:BriskImageDynaLib;
      
      private var _1780140989iconTopLeft:BriskImageDynaLib;
      
      private var _1177184812itemIcon:BriskImageDynaLib;
      
      private var _283910695masterBG:BriskImageDynaLib;
      
      private var _1360146064miniIcon:BriskImageDynaLib;
      
      private var _1360135771miniInfo:LocaLabel;
      
      private var _315061426priceBG:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CityTreasuryInternalPackItemVo;
      
      private var _dirty:Boolean;
      
      private var _currentState:String = "normal";
      
      public function CityTreasuryPackItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(_loc1_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc2_)
               {
                  this.minWidth = 78;
                  if(_loc1_ || _loc2_)
                  {
                     this.minHeight = 72;
                     if(_loc1_ || _loc1_)
                     {
                     }
                     addr119:
                     this.addEventListener("rollOver",this.___CityTreasuryPackItemRenderer_ItemRenderer1_rollOver);
                     if(_loc1_)
                     {
                        addr126:
                        this.addEventListener("rollOut",this.___CityTreasuryPackItemRenderer_ItemRenderer1_rollOut);
                        if(_loc1_ || _loc2_)
                        {
                        }
                        §§goto(addr206);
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
                  §§goto(addr138);
               }
               this.autoDrawBackground = false;
               if(_loc2_ && _loc1_)
               {
               }
               §§goto(addr126);
            }
            §§goto(addr112);
         }
         this.mxmlContent = [this._CityTreasuryPackItemRenderer_BriskImageDynaLib1_i(),this._CityTreasuryPackItemRenderer_BriskImageDynaLib2_i(),this._CityTreasuryPackItemRenderer_BriskImageDynaLib3_i(),this._CityTreasuryPackItemRenderer_VGroup1_c(),this._CityTreasuryPackItemRenderer_BriskImageDynaLib6_i(),this._CityTreasuryPackItemRenderer_BriskImageDynaLib7_i()];
         if(!(_loc2_ && _loc1_))
         {
            this.currentState = "normal";
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr126);
         }
         addr112:
         this.addEventListener("creationComplete",this.___CityTreasuryPackItemRenderer_ItemRenderer1_creationComplete);
         if(_loc1_)
         {
            §§goto(addr119);
         }
         addr138:
         addr206:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
               §§goto(addr43);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr43:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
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
            this.autoDrawBackground = false;
         }
      }
      
      override public function set selected(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(param1)
            {
               if(_loc2_ || _loc2_)
               {
                  §§push(this.getCurrentRendererState());
                  if(_loc2_)
                  {
                     §§push("over");
                     if(!_loc3_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc2_ || _loc3_)
                           {
                              this._currentState = "overAndSelected";
                              if(_loc2_ || _loc3_)
                              {
                              }
                              addr77:
                           }
                        }
                        else
                        {
                           §§push(this.getCurrentRendererState());
                           if(_loc2_)
                           {
                           }
                           addr88:
                           if(§§pop() == §§pop())
                           {
                              if(!_loc3_)
                              {
                                 addr91:
                                 this._currentState = "over";
                                 if(_loc2_ || _loc3_)
                                 {
                                 }
                              }
                           }
                           else
                           {
                              this._currentState = "normal";
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        §§goto(addr110);
                     }
                     addr69:
                     if(§§pop() == §§pop())
                     {
                        if(_loc2_)
                        {
                           this._currentState = "selected";
                           if(_loc3_)
                           {
                              §§goto(addr91);
                           }
                           §§goto(addr110);
                        }
                     }
                     §§goto(addr77);
                  }
                  §§push("normal");
                  if(!(_loc3_ && param1))
                  {
                     §§goto(addr69);
                  }
                  else
                  {
                     §§goto(addr88);
                  }
               }
               §§goto(addr77);
            }
            else
            {
               §§push(this.getCurrentRendererState());
            }
            §§goto(addr88);
            §§push("overAndSelected");
         }
         super.selected = param1;
         addr110:
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.data = param1;
            if(_loc2_)
            {
               if(!RandomUtilities.isEqual(this._data,param1))
               {
                  if(!_loc3_)
                  {
                     this._dirty = true;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr49);
            }
            §§goto(addr47);
         }
         this._data = CityTreasuryInternalPackItemVo(param1);
         if(!_loc3_)
         {
            addr47:
            invalidateProperties();
            §§goto(addr49);
         }
         addr49:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(Boolean(this._data));
            if(_loc1_ || _loc1_)
            {
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§pop();
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(this._dirty);
                        if(_loc1_)
                        {
                        }
                     }
                     addr88:
                     this.itemIcon.briskDynaVo = this._data.smallPackGfx;
                     if(!_loc2_)
                     {
                        this.iconTopLeft.briskDynaVo = this._data.smallTopLeftIconGfx;
                        addr96:
                        if(_loc2_)
                        {
                        }
                        §§goto(addr130);
                     }
                     this.miniInfo.text = LocaUtils.getThousendSeperatedNumber(this._data.packContentAmount);
                     if(!_loc2_)
                     {
                        toolTip = this._data.tooltip;
                        if(_loc2_)
                        {
                        }
                        addr130:
                        return;
                     }
                  }
               }
               addr47:
               if(§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                     this._dirty = false;
                     if(_loc1_)
                     {
                        this.iconBG.briskDynaVo = this._data.listBackgroundGfx;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr96);
                     }
                     this.miniIcon.briskDynaVo = this._data.amountIconGfx;
                     if(!(_loc2_ && _loc1_))
                     {
                        §§goto(addr88);
                     }
                  }
                  §§goto(addr96);
               }
            }
            §§goto(addr47);
            §§push(§§pop());
         }
         super.commitProperties();
         §§goto(addr96);
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.setCurrentState("over",false);
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!selected)
            {
               if(!_loc2_)
               {
                  this.setCurrentState("normal",false);
               }
            }
         }
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this._currentState = param1;
            if(!(_loc4_ && Boolean(param1)))
            {
               super.setCurrentState(param1,param2);
            }
         }
      }
      
      override protected function getCurrentRendererState() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._currentState);
            if(!(_loc2_ && _loc1_))
            {
               if(§§pop() != "")
               {
                  if(_loc2_)
                  {
                  }
               }
               return super.getCurrentRendererState();
            }
            §§goto(addr37);
         }
         addr37:
         this._currentState;
         return §§pop();
      }
      
      override public function get measuredWidth() : Number
      {
         return this.minWidth;
      }
      
      override public function get measuredHeight() : Number
      {
         return this.minHeight;
      }
      
      private function _CityTreasuryPackItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr56);
         }
         _loc1_.dynaBmpSourceName = "item_master_bg_normal";
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && _loc2_))
            {
               addr56:
               _loc1_.top = 3;
               if(_loc2_)
               {
                  _loc1_.id = "masterBG";
                  if(_loc2_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                     §§goto(addr98);
                  }
                  _loc1_.document = this;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr98);
               }
               BindingManager.executeBindings(this,"masterBG",this.masterBG);
            }
            §§goto(addr98);
         }
         addr98:
         this.masterBG = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _CityTreasuryPackItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "item_amount_bg";
               if(_loc3_)
               {
                  _loc1_.top = 66;
                  if(!_loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr79:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr100);
                  }
                  §§goto(addr94);
               }
               §§goto(addr84);
            }
         }
         _loc1_.id = "priceBG";
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr79);
               }
            }
            addr84:
            this.priceBG = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               addr94:
               BindingManager.executeBindings(this,"priceBG",this.priceBG);
               §§goto(addr100);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _CityTreasuryPackItemRenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.top = 6;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                     _loc1_.id = "iconBG";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || _loc2_)
                           {
                           }
                           §§goto(addr84);
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         this.iconBG = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr84);
         }
         addr84:
         BindingManager.executeBindings(this,"iconBG",this.iconBG);
         return _loc1_;
      }
      
      private function _CityTreasuryPackItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 1;
            if(_loc2_ || _loc2_)
            {
               _loc1_.top = 8;
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr72:
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        addr82:
                        _loc1_.document = this;
                     }
                  }
               }
               addr63:
               _loc1_.mxmlContent = [this._CityTreasuryPackItemRenderer_VGroup2_c(),this._CityTreasuryPackItemRenderer_HGroup1_c()];
               if(!_loc3_)
               {
                  §§goto(addr72);
               }
               §§goto(addr82);
            }
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               §§goto(addr63);
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryPackItemRenderer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 60;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 64;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr57);
            }
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               §§goto(addr57);
            }
            addr57:
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._CityTreasuryPackItemRenderer_BriskImageDynaLib4_i()];
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr86);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr86:
               _loc1_.document = this;
               return _loc1_;
            }
         }
         §§goto(addr57);
      }
      
      private function _CityTreasuryPackItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_improvementStore";
            if(_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr89);
            }
            addr74:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr89);
               }
            }
            §§goto(addr84);
         }
         _loc1_.verticalCenter = 0;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.id = "itemIcon";
            if(_loc3_ || _loc2_)
            {
            }
            addr84:
            this.itemIcon = _loc1_;
            if(_loc3_)
            {
               §§goto(addr89);
            }
            addr89:
            BindingManager.executeBindings(this,"itemIcon",this.itemIcon);
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _CityTreasuryPackItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.width = 60;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.minWidth = 1;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.maxWidth = 60;
                  if(_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.verticalAlign = "middle";
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr78:
                  _loc1_.mxmlContent = [this._CityTreasuryPackItemRenderer_BriskImageDynaLib5_i(),this._CityTreasuryPackItemRenderer_LocaLabel1_i()];
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               _loc1_.gap = 2;
               if(!_loc3_)
               {
                  §§goto(addr78);
               }
            }
            §§goto(addr97);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr97);
            }
         }
         addr97:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CityTreasuryPackItemRenderer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "mini_icon_good";
               if(_loc2_)
               {
                  _loc1_.minWidth = 14;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.minHeight = 14;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     addr108:
                     BindingManager.executeBindings(this,"miniIcon",this.miniIcon);
                  }
                  addr71:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        addr81:
                        _loc1_.document = this;
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                     §§goto(addr108);
                  }
               }
               §§goto(addr114);
            }
            _loc1_.id = "miniIcon";
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr71);
            }
            §§goto(addr81);
         }
         this.miniIcon = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr108);
         }
         addr114:
         return _loc1_;
      }
      
      private function _CityTreasuryPackItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxWidth = 52;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.maxDisplayedLines = 1;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.styleName = "tenLeftDark";
                  if(!_loc2_)
                  {
                     _loc1_.setStyle("paddingTop",5);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.id = "miniInfo";
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                                 _loc1_.document = this;
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                     §§goto(addr101);
                  }
               }
               this.miniInfo = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr101);
            }
         }
         BindingManager.executeBindings(this,"miniInfo",this.miniInfo);
         addr101:
         return _loc1_;
      }
      
      private function _CityTreasuryPackItemRenderer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.top = 0;
               if(_loc2_)
               {
               }
               addr52:
               _loc1_.id = "iconTopLeft";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr89:
               BindingManager.executeBindings(this,"iconTopLeft",this.iconTopLeft);
               §§goto(addr95);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  addr95:
                  return _loc1_;
               }
               §§goto(addr89);
            }
            addr79:
            this.iconTopLeft = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr89);
         }
         _loc1_.left = 5;
         if(!_loc2_)
         {
            §§goto(addr52);
         }
         §§goto(addr79);
      }
      
      private function _CityTreasuryPackItemRenderer_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "new_icon";
               if(_loc3_ && Boolean(this))
               {
               }
               addr44:
               _loc1_.height = 24;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.left = 5;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr113:
                  this.iconNew = _loc1_;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     BindingManager.executeBindings(this,"iconNew",this.iconNew);
                  }
               }
               _loc1_.visible = false;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.includeInLayout = false;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "iconNew";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                              _loc1_.document = this;
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
               }
               §§goto(addr113);
            }
            _loc1_.width = 24;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr44);
         }
         return _loc1_;
      }
      
      public function ___CityTreasuryPackItemRenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      public function ___CityTreasuryPackItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.rollOverHandler(param1);
         }
      }
      
      public function ___CityTreasuryPackItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1194063234iconBG;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1194063234iconBG = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconBG",_loc2_,param1));
            }
         }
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1638757991iconNew = param1;
                  if(_loc3_ && Boolean(param1))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconNew",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get iconTopLeft() : BriskImageDynaLib
      {
         return this._1780140989iconTopLeft;
      }
      
      public function set iconTopLeft(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1780140989iconTopLeft;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1780140989iconTopLeft = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconTopLeft",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1177184812itemIcon = param1;
                  if(_loc3_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemIcon",_loc2_,param1));
            }
         }
         addr62:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._283910695masterBG = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masterBG",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get miniIcon() : BriskImageDynaLib
      {
         return this._1360146064miniIcon;
      }
      
      public function set miniIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1360146064miniIcon;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"miniIcon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1360146064miniIcon = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get miniInfo() : LocaLabel
      {
         return this._1360135771miniInfo;
      }
      
      public function set miniInfo(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1360135771miniInfo;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1360135771miniInfo = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"miniInfo",_loc2_,param1));
                  }
               }
            }
         }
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
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceBG",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

