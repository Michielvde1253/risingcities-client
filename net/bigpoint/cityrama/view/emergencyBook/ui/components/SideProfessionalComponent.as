package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.states.State;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyAssignVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalSlotVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class SideProfessionalComponent extends Group implements IStateClient2
   {
      private var _1795780411professionalSlot:SideSpecialistSlotComponent;
      
      private var _1100650210reward1:ProgressThresholdIndicator;
      
      private var _1100650211reward2:ProgressThresholdIndicator;
      
      private var _1100650212reward3:ProgressThresholdIndicator;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _originalData:EmergencyAssignVo;
      
      private var _currentData:EmergencyAssignVo;
      
      private var _dataIsDirty:Boolean = false;
      
      private var _currentDataIsDirty:Boolean = false;
      
      public function SideProfessionalComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(!(_loc2_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
               addr64:
               this.currentState = "normal";
               if(_loc1_)
               {
               }
               §§goto(addr86);
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
            addr86:
            return;
         }
         this.mxmlContent = [this._SideProfessionalComponent_Group2_c()];
         if(_loc1_ || Boolean(this))
         {
         }
         §§goto(addr64);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr44);
            }
            this.__moduleFactoryInitialized = true;
            addr44:
            return;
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
      
      public function set originalData(param1:EmergencyAssignVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._originalData))
            {
               if(_loc2_)
               {
                  this._originalData = param1;
                  if(!_loc3_)
                  {
                     this._dataIsDirty = true;
                     if(_loc2_)
                     {
                     }
                  }
                  invalidateProperties();
               }
            }
         }
      }
      
      public function set currentData(param1:EmergencyAssignVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._currentData))
            {
               if(!_loc2_)
               {
                  this._currentData = param1;
                  if(!_loc2_)
                  {
                     this._currentDataIsDirty = true;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  invalidateProperties();
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(!(_loc1_ && _loc2_))
            {
               §§push(this._dataIsDirty);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     §§goto(addr139);
                  }
                  §§push(this._currentDataIsDirty);
               }
               if(§§pop())
               {
                  if(_loc1_ && _loc2_)
                  {
                  }
                  §§goto(addr132);
               }
               §§goto(addr139);
            }
            addr123:
            §§goto(addr125);
            §§push(this.reward1);
         }
         this._currentDataIsDirty = false;
         if(_loc2_)
         {
            §§goto(addr123);
         }
         addr139:
         if(_loc2_ || Boolean(this))
         {
            this._dataIsDirty = false;
            if(!(_loc1_ && _loc2_))
            {
               addr125:
               §§push(this.reward1);
               if(!(_loc1_ && Boolean(this)))
               {
                  addr128:
                  §§push(this._originalData.efficiencyProgressVo);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§pop().data = §§pop();
                     if(_loc2_ || _loc1_)
                     {
                        §§push(this.reward2);
                        if(!_loc1_)
                        {
                           §§push(this._originalData.luckProgressVo);
                           if(_loc2_)
                           {
                              §§pop().data = §§pop();
                              if(_loc2_)
                              {
                                 this.reward3.data = this._originalData.goofinessProgressVo;
                                 if(_loc1_)
                                 {
                                 }
                              }
                           }
                           addr137:
                           §§pop().updateXtraProgress(§§pop().progress);
                        }
                        addr134:
                        §§goto(addr137);
                        §§push(this._currentData.luckProgressVo);
                     }
                  }
                  §§pop().updateXtraProgress(§§pop().progress);
                  if(_loc2_)
                  {
                     addr132:
                     §§goto(addr134);
                     §§push(this.reward2);
                  }
               }
               §§goto(addr128);
               §§push(this._currentData.efficiencyProgressVo);
            }
         }
      }
      
      public function get professionalId() : Number
      {
         return this.professionalSlot.professionalId;
      }
      
      public function set professionalData(param1:ProfessionalSlotVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = null;
         if(_loc4_)
         {
            this.professionalSlot.data = param1;
            if(_loc4_)
            {
            }
            §§goto(addr95);
         }
         if(this._currentData)
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(ResourceManager.getInstance().getString(String("rcl.goods.goodname"),"rcl.goods.goodname." + this._originalData.rewardGfxId));
               if(!_loc3_)
               {
                  §§push(§§pop());
               }
               _loc2_ = §§pop();
               if(_loc4_)
               {
                  this.reward1.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.emergencyLayer"),String("rcl.tooltips.emergencyLayer.rewardOutputMock")).replace("{0}",this._originalData.rewardAmount.toString()).replace("{1}",param1.name);
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr95);
         }
         addr95:
         this.reward2.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.emergencyLayer"),String("rcl.tooltips.emergencyLayer.rewardTypeMock")).replace("{0}",_loc2_).replace("{1}",param1.name);
      }
      
      private function _SideProfessionalComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr88);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.top = 60;
            if(_loc3_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._SideProfessionalComponent_BriskImageDynaLib1_c(),this._SideProfessionalComponent_SideSpecialistSlotComponent1_i(),this._SideProfessionalComponent_VGroup1_c()];
               if(_loc2_)
               {
               }
               addr85:
               _loc1_.document = this;
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr85);
            }
         }
         addr88:
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "bg_blue_reward";
               if(_loc2_)
               {
               }
            }
            §§goto(addr58);
         }
         _loc1_.width = 218;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr58:
            _loc1_.height = 236;
            if(_loc2_)
            {
               addr63:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr71);
            }
            _loc1_.document = this;
            addr71:
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _SideProfessionalComponent_SideSpecialistSlotComponent1_i() : SideSpecialistSlotComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SideSpecialistSlotComponent = new SideSpecialistSlotComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.top = 10;
               if(!_loc3_)
               {
                  _loc1_.id = "professionalSlot";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                        addr83:
                        BindingManager.executeBindings(this,"professionalSlot",this.professionalSlot);
                     }
                  }
               }
               §§goto(addr89);
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr89);
         }
         this.professionalSlot = _loc1_;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr83);
         }
         addr89:
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.bottom = 75;
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               §§goto(addr102);
            }
            §§goto(addr56);
         }
         _loc1_.paddingLeft = 20;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.paddingRight = 20;
            if(_loc3_)
            {
            }
            §§goto(addr89);
         }
         addr56:
         _loc1_.gap = 3;
         if(_loc2_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._SideProfessionalComponent_HGroup1_c(),this._SideProfessionalComponent_HGroup2_c(),this._SideProfessionalComponent_HGroup3_c()];
            if(_loc2_ || Boolean(this))
            {
               addr89:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr102);
            }
         }
         _loc1_.document = this;
         addr102:
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr57);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._SideProfessionalComponent_Group3_c(),this._SideProfessionalComponent_ProgressThresholdIndicator1_i()];
            if(_loc2_ || _loc3_)
            {
               addr57:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr62:
                     _loc1_.document = this;
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr62);
      }
      
      private function _SideProfessionalComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 28;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 24;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._SideProfessionalComponent_BriskImageDynaLib2_c()];
                  if(_loc3_ || Boolean(this))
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
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.dynaBmpSourceName = "icon_rewardsize";
         if(_loc3_ || Boolean(this))
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
            }
            addr64:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr74:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _SideProfessionalComponent_ProgressThresholdIndicator1_i() : ProgressThresholdIndicator
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ProgressThresholdIndicator = new ProgressThresholdIndicator();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "reward1";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr90);
            }
            §§goto(addr84);
         }
         this.reward1 = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr84:
            BindingManager.executeBindings(this,"reward1",this.reward1);
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._SideProfessionalComponent_Group4_c(),this._SideProfessionalComponent_ProgressThresholdIndicator2_i()];
                  if(_loc2_)
                  {
                  }
                  addr77:
                  _loc1_.document = this;
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr77);
               }
            }
         }
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 28;
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.height = 24;
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._SideProfessionalComponent_BriskImageDynaLib3_c()];
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               addr71:
               _loc1_.document = this;
               §§goto(addr74);
            }
         }
         addr74:
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "icon_rewardsize2";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     addr74:
                     _loc1_.document = this;
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr74);
               }
            }
         }
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_ProgressThresholdIndicator2_i() : ProgressThresholdIndicator
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ProgressThresholdIndicator = new ProgressThresholdIndicator();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.id = "reward2";
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr79);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr79);
         }
         this.reward2 = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            BindingManager.executeBindings(this,"reward2",this.reward2);
         }
         addr79:
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.visible = false;
               if(_loc3_)
               {
               }
            }
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._SideProfessionalComponent_Group5_c(),this._SideProfessionalComponent_ProgressThresholdIndicator3_i()];
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 28;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.height = 24;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            _loc1_.mxmlContent = [this._SideProfessionalComponent_BriskImageDynaLib4_c()];
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "icon_rewardsize3";
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr74);
               }
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr74);
            }
         }
         addr74:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SideProfessionalComponent_ProgressThresholdIndicator3_i() : ProgressThresholdIndicator
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ProgressThresholdIndicator = new ProgressThresholdIndicator();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr46);
         }
         _loc1_.id = "reward3";
         if(!(_loc3_ && _loc2_))
         {
            addr46:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr58:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr73);
               }
            }
            this.reward3 = _loc1_;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr73);
            }
            addr73:
            BindingManager.executeBindings(this,"reward3",this.reward3);
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      [Bindable(event="propertyChange")]
      public function get professionalSlot() : SideSpecialistSlotComponent
      {
         return this._1795780411professionalSlot;
      }
      
      public function set professionalSlot(param1:SideSpecialistSlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1795780411professionalSlot;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1795780411professionalSlot = param1;
                  if(_loc4_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"professionalSlot",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get reward1() : ProgressThresholdIndicator
      {
         return this._1100650210reward1;
      }
      
      public function set reward1(param1:ProgressThresholdIndicator) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1100650210reward1;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1100650210reward1 = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"reward1",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get reward2() : ProgressThresholdIndicator
      {
         return this._1100650211reward2;
      }
      
      public function set reward2(param1:ProgressThresholdIndicator) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1100650211reward2;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1100650211reward2 = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"reward2",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get reward3() : ProgressThresholdIndicator
      {
         return this._1100650212reward3;
      }
      
      public function set reward3(param1:ProgressThresholdIndicator) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1100650212reward3;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1100650212reward3 = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"reward3",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
   }
}

