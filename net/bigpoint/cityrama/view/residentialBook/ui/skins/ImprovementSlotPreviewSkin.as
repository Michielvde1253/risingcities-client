package net.bigpoint.cityrama.view.residentialBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.states.State;
   import net.bigpoint.cityrama.view.citysquare.ui.components.SlimProgressBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ImprovementSlotComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class ImprovementSlotPreviewSkin extends SparkSkin implements IStateClient2
   {
      private var _1931666281fullProgressBar:SlimProgressBarComponent;
      
      private var _361121306improBadge:BriskImageDynaLib;
      
      private var _1926122798improBg:BriskImageDynaLib;
      
      private var _1429205699improvementGfx:BriskImageDynaLib;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _1234516103progressBarGroup:HGroup;
      
      private var _2053116446unlimitedGroup:HGroup;
      
      private var _2057214611unlimitedLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:ImprovementSlotComponent;
      
      public function ImprovementSlotPreviewSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.mxmlContent = [this._ImprovementSlotPreviewSkin_Group1_c()];
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr124);
               }
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               }),new State({
                  "name":"highlight",
                  "overrides":[]
               }),new State({
                  "name":"highlightOver",
                  "overrides":[]
               }),new State({
                  "name":"down",
                  "overrides":[]
               }),new State({
                  "name":"over",
                  "overrides":[]
               }),new State({
                  "name":"up",
                  "overrides":[]
               })];
               §§goto(addr65);
            }
            this.currentState = "normal";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr65);
         }
         this.addEventListener("creationComplete",this.___ImprovementSlotPreviewSkin_SparkSkin1_creationComplete);
         if(_loc2_)
         {
            addr65:
            §§goto(addr124);
         }
         addr124:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.unlimitedLabel.text = ResourceManager.getInstance().getString(String("rcl.booklayer.residentialImprovement"),String("rcl.booklayer.residentialImprovement.unlimited.capital"));
         }
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            §§push(currentState == "highlight");
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(§§pop());
               if(!(_loc3_ && param2))
               {
                  if(§§pop())
                  {
                     §§goto(addr163);
                  }
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push("highlightOver");
                        if(_loc4_)
                        {
                           param1 = §§pop();
                           if(_loc4_ || Boolean(this))
                           {
                           }
                           §§goto(addr144);
                        }
                     }
                     §§goto(addr163);
                  }
                  §§push(currentState == "highlight");
                  if(!_loc3_)
                  {
                     §§push(§§pop());
                     if(_loc4_)
                     {
                        if(!§§pop())
                        {
                           if(_loc4_)
                           {
                              §§pop();
                              if(_loc3_)
                              {
                              }
                              §§goto(addr131);
                           }
                        }
                        addr114:
                        §§push(§§pop());
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr163);
                  }
               }
               §§goto(addr136);
            }
            addr154:
            if(§§pop())
            {
               if(!(_loc3_ && _loc3_))
               {
                  addr163:
                  if(!_loc3_)
                  {
                     §§pop();
                     addr144:
                     if(_loc4_ || param2)
                     {
                        §§push(param1);
                        if(!(_loc3_ && _loc3_))
                        {
                           §§push("over");
                           if(!_loc3_)
                           {
                              §§push(§§pop() == §§pop());
                              if(_loc4_ || param2)
                              {
                              }
                           }
                           addr133:
                           §§push(§§pop() == §§pop());
                           if(_loc4_)
                           {
                              addr136:
                              if(§§pop())
                              {
                                 if(_loc4_ || Boolean(param1))
                                 {
                                 }
                              }
                              §§goto(addr171);
                           }
                        }
                        addr132:
                        §§goto(addr133);
                        §§push("up");
                     }
                     §§push(this.hostComponent.highlight);
                  }
                  §§pop();
                  if(_loc4_ || param2)
                  {
                     addr131:
                     §§goto(addr132);
                     §§push(param1);
                  }
                  param1 = "highlight";
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr171);
                  }
                  addr171:
                  super.setCurrentState(param1,param2);
                  return;
               }
            }
            §§goto(addr136);
         }
         §§push(currentState == "highlightOver");
         if(!(_loc3_ && param2))
         {
            §§goto(addr114);
         }
         §§goto(addr154);
      }
      
      private function _ImprovementSlotPreviewSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 138;
            if(_loc2_)
            {
            }
            _loc1_.mxmlContent = [this._ImprovementSlotPreviewSkin_BriskImageDynaLib1_c(),this._ImprovementSlotPreviewSkin_VGroup1_c()];
            §§goto(addr36);
         }
         _loc1_.height = 138;
         if(!_loc3_)
         {
            addr36:
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     addr67:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr67);
      }
      
      private function _ImprovementSlotPreviewSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "slot_highlight";
               if(_loc2_)
               {
               }
               §§goto(addr61);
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
      
      private function _ImprovementSlotPreviewSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr113);
            }
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
            }
            §§goto(addr100);
         }
         _loc1_.gap = 0;
         if(_loc3_)
         {
            _loc1_.paddingTop = 8;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr100);
         }
         _loc1_.verticalCenter = -3;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ImprovementSlotPreviewSkin_Group2_c(),this._ImprovementSlotPreviewSkin_HGroup2_i(),this._ImprovementSlotPreviewSkin_HGroup3_i()];
            if(!(_loc2_ && Boolean(this)))
            {
               addr100:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr110:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr113);
            }
            addr113:
            return _loc1_;
         }
         §§goto(addr110);
      }
      
      private function _ImprovementSlotPreviewSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.alpha = 0.5;
            if(_loc2_)
            {
            }
            §§goto(addr44);
         }
         _loc1_.mxmlContent = [this._ImprovementSlotPreviewSkin_BriskImageDynaLib2_i(),this._ImprovementSlotPreviewSkin_HGroup1_c(),this._ImprovementSlotPreviewSkin_BriskImageDynaLib4_i(),this._ImprovementSlotPreviewSkin_BriskImageDynaLib5_i()];
         if(!_loc3_)
         {
            addr44:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr49:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr49);
      }
      
      private function _ImprovementSlotPreviewSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "hip_cardboard_small";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "improBg";
                  if(_loc3_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     this.improBg = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            BindingManager.executeBindings(this,"improBg",this.improBg);
         }
         return _loc1_;
      }
      
      private function _ImprovementSlotPreviewSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.height = 118;
            if(_loc2_)
            {
               _loc1_.width = 118;
               if(_loc2_ || _loc2_)
               {
               }
            }
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._ImprovementSlotPreviewSkin_BriskImageDynaLib3_i()];
                  if(_loc2_)
                  {
                  }
                  addr70:
                  _loc1_.document = this;
               }
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr70);
            }
         }
         addr73:
         return _loc1_;
      }
      
      private function _ImprovementSlotPreviewSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_improvements_small";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "improvement_small_100000";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "improvementGfx";
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr68:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr84);
               }
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr68);
            }
            §§goto(addr78);
         }
         addr73:
         this.improvementGfx = _loc1_;
         if(_loc2_)
         {
            addr78:
            BindingManager.executeBindings(this,"improvementGfx",this.improvementGfx);
         }
         addr84:
         return _loc1_;
      }
      
      private function _ImprovementSlotPreviewSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.left = 3;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.dynaBmpSourceName = "hip_badge_common_small";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr90);
               }
            }
            _loc1_.id = "improBadge";
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               addr74:
               this.improBadge = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
                  BindingManager.executeBindings(this,"improBadge",this.improBadge);
               }
            }
            §§goto(addr90);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr74);
         }
         addr90:
         return _loc1_;
      }
      
      private function _ImprovementSlotPreviewSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "icon_info_over";
               if(!_loc2_)
               {
                  _loc1_.bottom = 9;
                  if(_loc3_)
                  {
                     _loc1_.right = 9;
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.id = "infoIcon";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     addr84:
                     BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
                  }
               }
               this.infoIcon = _loc1_;
               if(!_loc2_)
               {
                  §§goto(addr84);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementSlotPreviewSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.width = 118;
                  if(_loc2_)
                  {
                     _loc1_.includeInLayout = true;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr81);
                  }
                  addr64:
                  _loc1_.height = 12;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr81);
                  }
                  §§goto(addr113);
               }
            }
            _loc1_.id = "progressBarGroup";
            if(_loc2_ || _loc3_)
            {
               addr113:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     addr123:
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr81);
                  }
                  §§goto(addr150);
               }
               this.progressBarGroup = _loc1_;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr150);
               }
               addr81:
               _loc1_.alpha = 0.5;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._ImprovementSlotPreviewSkin_SlimProgressBarComponent1_i()];
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr150:
                  BindingManager.executeBindings(this,"progressBarGroup",this.progressBarGroup);
               }
               return _loc1_;
            }
            §§goto(addr123);
         }
         _loc1_.visible = true;
         if(_loc2_ || _loc3_)
         {
         }
         §§goto(addr64);
      }
      
      private function _ImprovementSlotPreviewSkin_SlimProgressBarComponent1_i() : SlimProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SlimProgressBarComponent = new SlimProgressBarComponent();
         if(!_loc2_)
         {
            _loc1_.width = 116;
            if(_loc3_)
            {
               _loc1_.progress = 1;
               if(!_loc2_)
               {
                  _loc1_.id = "fullProgressBar";
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr80);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
         }
         this.fullProgressBar = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            addr74:
            BindingManager.executeBindings(this,"fullProgressBar",this.fullProgressBar);
            §§goto(addr80);
         }
         addr80:
         return _loc1_;
      }
      
      private function _ImprovementSlotPreviewSkin_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "bottom";
               if(_loc2_)
               {
               }
               §§goto(addr98);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.height = 12;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.includeInLayout = false;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.visible = false;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.alpha = 0.5;
                        if(_loc2_)
                        {
                           _loc1_.mxmlContent = [this._ImprovementSlotPreviewSkin_LocaLabel1_i()];
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                        §§goto(addr110);
                     }
                  }
               }
               §§goto(addr98);
            }
            _loc1_.id = "unlimitedGroup";
            if(_loc2_)
            {
               addr98:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr110:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr131);
                  }
               }
               this.unlimitedGroup = _loc1_;
               if(_loc2_ || _loc3_)
               {
               }
               addr131:
               return _loc1_;
            }
            §§goto(addr110);
         }
         BindingManager.executeBindings(this,"unlimitedGroup",this.unlimitedGroup);
         §§goto(addr110);
      }
      
      private function _ImprovementSlotPreviewSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "unlimitedLabel";
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc3_)
               {
                  _loc1_.text = "dev: UNLIMITED";
                  if(!_loc2_)
                  {
                     _loc1_.percentWidth = 90;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.id = "unlimitedLabel";
                        if(_loc3_ || Boolean(_loc1_))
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
                  §§goto(addr95);
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr89);
         }
         this.unlimitedLabel = _loc1_;
         if(_loc3_ || _loc2_)
         {
            addr89:
            BindingManager.executeBindings(this,"unlimitedLabel",this.unlimitedLabel);
            §§goto(addr95);
         }
         addr95:
         return _loc1_;
      }
      
      public function ___ImprovementSlotPreviewSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get fullProgressBar() : SlimProgressBarComponent
      {
         return this._1931666281fullProgressBar;
      }
      
      public function set fullProgressBar(param1:SlimProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1931666281fullProgressBar;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1931666281fullProgressBar = param1;
                  if(_loc4_ && Boolean(_loc2_))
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fullProgressBar",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get improBadge() : BriskImageDynaLib
      {
         return this._361121306improBadge;
      }
      
      public function set improBadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._361121306improBadge;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._361121306improBadge = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improBadge",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get improBg() : BriskImageDynaLib
      {
         return this._1926122798improBg;
      }
      
      public function set improBg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1926122798improBg;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1926122798improBg = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improBg",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementGfx() : BriskImageDynaLib
      {
         return this._1429205699improvementGfx;
      }
      
      public function set improvementGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1429205699improvementGfx;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1429205699improvementGfx = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementGfx",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._177606215infoIcon = param1;
                  if(!(_loc3_ && _loc3_))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBarGroup() : HGroup
      {
         return this._1234516103progressBarGroup;
      }
      
      public function set progressBarGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1234516103progressBarGroup;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1234516103progressBarGroup = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBarGroup",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get unlimitedGroup() : HGroup
      {
         return this._2053116446unlimitedGroup;
      }
      
      public function set unlimitedGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2053116446unlimitedGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"unlimitedGroup",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._2053116446unlimitedGroup = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  §§goto(addr54);
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get unlimitedLabel() : LocaLabel
      {
         return this._2057214611unlimitedLabel;
      }
      
      public function set unlimitedLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2057214611unlimitedLabel;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._2057214611unlimitedLabel = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"unlimitedLabel",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : ImprovementSlotComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:ImprovementSlotComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr78:
      }
   }
}

