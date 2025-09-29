package net.bigpoint.cityrama.view.residentialBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ImprovementSlotComponent;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.SlimProgressBarTimer;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class ImprovementSlotActiveSkin extends SparkSkin implements IStateClient2
   {
      private var _1146242587_ImprovementSlotActiveSkin_BriskImageDynaLib1:BriskImageDynaLib;
      
      private var _1239502522_ImprovementSlotActiveSkin_Group2:Group;
      
      private var _361121306improBadge:BriskImageDynaLib;
      
      private var _1926122798improBg:BriskImageDynaLib;
      
      private var _1429205699improvementGfx:BriskImageDynaLib;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _1234516103progressBarGroup:HGroup;
      
      private var _1750990121slimProgressBar:SlimProgressBarTimer;
      
      private var _2053116446unlimitedGroup:HGroup;
      
      private var _2057214611unlimitedLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:ImprovementSlotComponent;
      
      public function ImprovementSlotActiveSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.mxmlContent = [this._ImprovementSlotActiveSkin_Group1_c()];
                  if(_loc1_)
                  {
                  }
                  addr46:
                  this.addEventListener("creationComplete",this.___ImprovementSlotActiveSkin_SparkSkin1_creationComplete);
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               this.currentState = "normal";
               if(_loc2_)
               {
                  §§goto(addr46);
               }
            }
            §§goto(addr264);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         }),new State({
            "name":"highlight",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotActiveSkin_BriskImageDynaLib1",
               "name":"dynaBmpSourceName",
               "value":"slot_highlight"
            }),new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotActiveSkin_Group2",
               "name":"alpha",
               "value":1
            }),new SetProperty().initializeFromObject({
               "target":"progressBarGroup",
               "name":"alpha",
               "value":1
            }),new SetProperty().initializeFromObject({
               "target":"unlimitedGroup",
               "name":"alpha",
               "value":1
            })]
         }),new State({
            "name":"highlightOver",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotActiveSkin_BriskImageDynaLib1",
               "name":"dynaBmpSourceName",
               "value":"slot_highlight"
            }),new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotActiveSkin_Group2",
               "name":"alpha",
               "value":0.5
            }),new SetProperty().initializeFromObject({
               "target":"progressBarGroup",
               "name":"alpha",
               "value":0.5
            }),new SetProperty().initializeFromObject({
               "target":"unlimitedGroup",
               "name":"alpha",
               "value":0.5
            })]
         }),new State({
            "name":"down",
            "overrides":[]
         }),new State({
            "name":"over",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotActiveSkin_BriskImageDynaLib1",
               "name":"dynaBmpSourceName",
               "value":"slot_highlight"
            }),new SetProperty().initializeFromObject({
               "target":"infoIcon",
               "name":"dynaBmpSourceName",
               "value":"icon_info_over"
            })]
         }),new State({
            "name":"up",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotActiveSkin_BriskImageDynaLib1",
               "name":"dynaBmpSourceName",
               "value":"slot_green"
            }),new SetProperty().initializeFromObject({
               "target":"_ImprovementSlotActiveSkin_Group2",
               "name":"alpha",
               "value":1
            }),new SetProperty().initializeFromObject({
               "target":"progressBarGroup",
               "name":"alpha",
               "value":1
            }),new SetProperty().initializeFromObject({
               "target":"unlimitedGroup",
               "name":"alpha",
               "value":1
            })]
         })];
         addr264:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr42);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || _loc2_)
            {
               addr42:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.unlimitedLabel.text = ResourceManager.getInstance().getString(String("rcl.booklayer.residentialImprovement"),String("rcl.booklayer.residentialImprovement.unlimited.capital"));
         }
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            §§push(currentState == "highlight");
            if(!(_loc3_ && param2))
            {
               §§push(§§pop());
               if(_loc4_ || param2)
               {
                  if(§§pop())
                  {
                     addr133:
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§pop();
                        addr161:
                        if(_loc4_ || param2)
                        {
                           §§push(param1);
                           if(!_loc3_)
                           {
                              addr143:
                              §§push("over");
                              if(_loc4_)
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc4_ || _loc3_)
                                 {
                                 }
                                 addr110:
                                 §§push(§§pop());
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc3_)
                                       {
                                       }
                                       addr164:
                                       if(§§pop())
                                       {
                                          if(_loc4_)
                                          {
                                             addr168:
                                             param1 = "highlight";
                                             §§goto(addr167);
                                          }
                                       }
                                    }
                                    addr129:
                                    §§push(§§pop());
                                 }
                              }
                              §§push(§§pop() == §§pop());
                              if(!(_loc3_ && _loc3_))
                              {
                                 addr158:
                                 if(§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                    }
                                    addr167:
                                    if(_loc3_)
                                    {
                                    }
                                    return;
                                 }
                              }
                              §§goto(addr164);
                           }
                           addr142:
                           §§goto(addr143);
                           §§push("up");
                        }
                        §§goto(addr164);
                        §§push(this.hostComponent.highlight);
                     }
                     §§pop();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        addr141:
                        §§goto(addr142);
                        §§push(param1);
                     }
                     §§goto(addr161);
                  }
                  if(§§pop())
                  {
                     if(_loc4_ || Boolean(param1))
                     {
                        §§push("highlightOver");
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           param1 = §§pop();
                           if(_loc3_ && param2)
                           {
                           }
                           §§goto(addr141);
                        }
                        §§goto(addr168);
                     }
                  }
                  §§push(currentState == "highlight");
                  if(_loc4_ || Boolean(this))
                  {
                     §§goto(addr110);
                  }
               }
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     §§goto(addr133);
                  }
               }
               §§goto(addr158);
            }
            §§pop();
            if(!_loc3_)
            {
               §§push(currentState == "highlightOver");
               if(!_loc3_)
               {
                  §§goto(addr129);
               }
               §§goto(addr158);
            }
            §§goto(addr168);
         }
         super.setCurrentState(param1,param2);
         §§goto(addr168);
      }
      
      private function _ImprovementSlotActiveSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 138;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.height = 138;
               if(_loc3_)
               {
               }
               §§goto(addr75);
            }
            §§goto(addr67);
         }
         _loc1_.mxmlContent = [this._ImprovementSlotActiveSkin_BriskImageDynaLib1_i(),this._ImprovementSlotActiveSkin_VGroup1_c()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr67:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr75);
         }
         addr75:
         return _loc1_;
      }
      
      private function _ImprovementSlotActiveSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr93);
         }
         _loc1_.dynaBmpSourceName = "slot_green";
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.id = "_ImprovementSlotActiveSkin_BriskImageDynaLib1";
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr83);
            }
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            addr83:
            this._ImprovementSlotActiveSkin_BriskImageDynaLib1 = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"_ImprovementSlotActiveSkin_BriskImageDynaLib1",this._ImprovementSlotActiveSkin_BriskImageDynaLib1);
         return _loc1_;
      }
      
      private function _ImprovementSlotActiveSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(!_loc3_)
                  {
                     _loc1_.gap = 0;
                     if(!_loc3_)
                     {
                        _loc1_.paddingTop = 8;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           _loc1_.verticalCenter = -3;
                           if(_loc2_)
                           {
                              _loc1_.mxmlContent = [this._ImprovementSlotActiveSkin_Group2_i(),this._ImprovementSlotActiveSkin_HGroup2_i(),this._ImprovementSlotActiveSkin_HGroup3_i()];
                              if(!(_loc3_ && Boolean(_loc1_)))
                              {
                                 if(!_loc1_.document)
                                 {
                                    if(_loc2_ || _loc3_)
                                    {
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               §§goto(addr107);
            }
         }
         _loc1_.document = this;
         addr107:
         return _loc1_;
      }
      
      private function _ImprovementSlotActiveSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._ImprovementSlotActiveSkin_BriskImageDynaLib2_i(),this._ImprovementSlotActiveSkin_HGroup1_c(),this._ImprovementSlotActiveSkin_BriskImageDynaLib4_i(),this._ImprovementSlotActiveSkin_BriskImageDynaLib5_i()];
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "_ImprovementSlotActiveSkin_Group2";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr77);
               }
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr77);
            }
         }
         BindingManager.executeBindings(this,"_ImprovementSlotActiveSkin_Group2",this._ImprovementSlotActiveSkin_Group2);
         addr77:
         this._ImprovementSlotActiveSkin_Group2 = _loc1_;
         if(_loc2_ && Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _ImprovementSlotActiveSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "hip_cardboard_small";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.id = "improBg";
                  if(_loc2_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr89);
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            addr78:
            this.improBg = _loc1_;
            if(_loc2_)
            {
               addr83:
               BindingManager.executeBindings(this,"improBg",this.improBg);
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _ImprovementSlotActiveSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.height = 118;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.width = 118;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
                  addr69:
                  _loc1_.mxmlContent = [this._ImprovementSlotActiveSkin_BriskImageDynaLib3_i()];
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
               }
            }
            §§goto(addr89);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr69);
         }
         addr89:
         return _loc1_;
      }
      
      private function _ImprovementSlotActiveSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_improvements_small";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "improvement_small_100000";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "improvementGfx";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     addr84:
                     this.improvementGfx = _loc1_;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr100);
            }
            §§goto(addr94);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr84);
         }
         addr94:
         BindingManager.executeBindings(this,"improvementGfx",this.improvementGfx);
         addr100:
         return _loc1_;
      }
      
      private function _ImprovementSlotActiveSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr79:
            this.improBadge = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               BindingManager.executeBindings(this,"improBadge",this.improBadge);
            }
            §§goto(addr95);
         }
         _loc1_.left = 3;
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "hip_badge_common_small";
            if(_loc3_)
            {
            }
            §§goto(addr95);
         }
         _loc1_.id = "improBadge";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr95:
                  return _loc1_;
               }
            }
         }
         §§goto(addr79);
      }
      
      private function _ImprovementSlotActiveSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "icon_info";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.bottom = 9;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.right = 9;
               if(_loc3_ && _loc2_)
               {
               }
            }
            _loc1_.id = "infoIcon";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr99);
                  }
               }
               this.infoIcon = _loc1_;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr99);
            }
         }
         BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
         addr99:
         return _loc1_;
      }
      
      private function _ImprovementSlotActiveSkin_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.width = 118;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr61:
                  _loc1_.visible = true;
                  if(_loc2_ || _loc3_)
                  {
                     addr71:
                     _loc1_.height = 12;
                     if(_loc2_)
                     {
                     }
                     addr83:
                     _loc1_.id = "progressBarGroup";
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr126);
                  }
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr120);
                     }
                  }
               }
               §§goto(addr115);
            }
            _loc1_.includeInLayout = true;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr61);
            }
            §§goto(addr71);
         }
         _loc1_.mxmlContent = [this._ImprovementSlotActiveSkin_SlimProgressBarTimer1_i()];
         if(!_loc3_)
         {
            §§goto(addr83);
         }
         addr115:
         this.progressBarGroup = _loc1_;
         if(_loc2_)
         {
            addr120:
            BindingManager.executeBindings(this,"progressBarGroup",this.progressBarGroup);
            §§goto(addr126);
         }
         addr126:
         return _loc1_;
      }
      
      private function _ImprovementSlotActiveSkin_SlimProgressBarTimer1_i() : SlimProgressBarTimer
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SlimProgressBarTimer = new SlimProgressBarTimer();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 116;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.revertProgress = true;
               if(_loc2_)
               {
                  _loc1_.id = "slimProgressBar";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        addr83:
                        BindingManager.executeBindings(this,"slimProgressBar",this.slimProgressBar);
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr83);
               }
               this.slimProgressBar = _loc1_;
               if(_loc2_)
               {
                  §§goto(addr83);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementSlotActiveSkin_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "bottom";
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.height = 12;
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.includeInLayout = false;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr137);
                     }
                     addr131:
                     BindingManager.executeBindings(this,"unlimitedGroup",this.unlimitedGroup);
                     §§goto(addr137);
                  }
               }
               addr104:
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr121);
               }
               §§goto(addr131);
            }
            _loc1_.visible = false;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._ImprovementSlotActiveSkin_LocaLabel1_i()];
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "unlimitedGroup";
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr121);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr104);
            }
         }
         addr121:
         this.unlimitedGroup = _loc1_;
         if(_loc2_ && Boolean(_loc1_))
         {
         }
         addr137:
         return _loc1_;
      }
      
      private function _ImprovementSlotActiveSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "unlimitedLabel";
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.text = "dev: UNLIMITED";
                  if(_loc3_)
                  {
                     _loc1_.percentWidth = 90;
                     if(!_loc2_)
                     {
                        _loc1_.id = "unlimitedLabel";
                        if(_loc3_)
                        {
                        }
                     }
                     addr84:
                     this.unlimitedLabel = _loc1_;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr95);
                  }
               }
               §§goto(addr89);
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr74:
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr84);
               }
               addr89:
               BindingManager.executeBindings(this,"unlimitedLabel",this.unlimitedLabel);
               addr95:
               return _loc1_;
            }
         }
         §§goto(addr84);
      }
      
      public function ___ImprovementSlotActiveSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _ImprovementSlotActiveSkin_BriskImageDynaLib1() : BriskImageDynaLib
      {
         return this._1146242587_ImprovementSlotActiveSkin_BriskImageDynaLib1;
      }
      
      public function set _ImprovementSlotActiveSkin_BriskImageDynaLib1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1146242587_ImprovementSlotActiveSkin_BriskImageDynaLib1;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1146242587_ImprovementSlotActiveSkin_BriskImageDynaLib1 = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ImprovementSlotActiveSkin_BriskImageDynaLib1",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _ImprovementSlotActiveSkin_Group2() : Group
      {
         return this._1239502522_ImprovementSlotActiveSkin_Group2;
      }
      
      public function set _ImprovementSlotActiveSkin_Group2(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1239502522_ImprovementSlotActiveSkin_Group2;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1239502522_ImprovementSlotActiveSkin_Group2 = param1;
                  if(_loc3_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_ImprovementSlotActiveSkin_Group2",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr64);
            }
         }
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
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._361121306improBadge = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improBadge",_loc2_,param1));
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1926122798improBg;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1926122798improBg = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improBg",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr54);
            }
         }
         addr62:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1429205699improvementGfx = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementGfx",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._177606215infoIcon = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBarGroup() : HGroup
      {
         return this._1234516103progressBarGroup;
      }
      
      public function set progressBarGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1234516103progressBarGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1234516103progressBarGroup = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBarGroup",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get slimProgressBar() : SlimProgressBarTimer
      {
         return this._1750990121slimProgressBar;
      }
      
      public function set slimProgressBar(param1:SlimProgressBarTimer) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1750990121slimProgressBar;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1750990121slimProgressBar = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slimProgressBar",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§goto(addr65);
            }
         }
         addr73:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._2053116446unlimitedGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"unlimitedGroup",_loc2_,param1));
         addr67:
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._2057214611unlimitedLabel = param1;
                  if(_loc3_ || Boolean(_loc2_))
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
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"unlimitedLabel",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : ImprovementSlotComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:ImprovementSlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr72);
         }
         this._213507019hostComponent = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
         }
         addr72:
      }
   }
}

