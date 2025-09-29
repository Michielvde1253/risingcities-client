package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.states.State;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyAssignVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class SideRewardComponent extends Group implements IStateClient2
   {
      private var _1177331774itemName:LocaLabel;
      
      private var _1100650210reward1:ProgressThresholdIndicator;
      
      private var _1100650211reward2:ProgressThresholdIndicator;
      
      private var _1100650212reward3:ProgressThresholdIndicator;
      
      private var _878022508rewardImage:BriskImageDynaLib;
      
      private var _97174925rewardImageGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:EmergencyAssignVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function SideRewardComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc1_)
               {
               }
               §§goto(addr87);
            }
            this.mxmlContent = [this._SideRewardComponent_Group2_c()];
            if(!(_loc1_ && _loc1_))
            {
               this.currentState = "normal";
               if(_loc2_)
               {
               }
            }
            §§goto(addr87);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr87:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(param1))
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      public function set data(param1:EmergencyAssignVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr48);
         }
         this._data = param1;
         if(!_loc2_)
         {
            this._dataIsDirty = true;
            if(_loc3_)
            {
            }
            §§goto(addr48);
         }
         invalidateProperties();
         addr48:
      }
      
      override protected function commitProperties() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:* = null;
         var _loc2_:* = null;
         var _loc3_:* = null;
         if(_loc4_ || Boolean(_loc3_))
         {
            super.commitProperties();
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               if(this._dataIsDirty)
               {
                  if(_loc4_)
                  {
                     §§push(this._data.rewardGfxId + "_");
                     if(!_loc5_)
                     {
                        §§push(§§pop() + this._data.rewardAmount);
                     }
                     §§push(§§pop());
                     if(_loc4_ || Boolean(_loc3_))
                     {
                        _loc1_ = §§pop();
                        if(_loc4_)
                        {
                           this.rewardImage.dynaBmpSourceName = _loc1_;
                           if(_loc4_ || Boolean(_loc1_))
                           {
                              this._dataIsDirty = false;
                              if(!_loc5_)
                              {
                                 §§push(ResourceManager.getInstance());
                                 if(!_loc5_)
                                 {
                                    §§push(§§pop().getString(String("rcl.goods.goodname"),"rcl.goods.goodname." + this._data.rewardGfxId));
                                    if(!_loc5_)
                                    {
                                       §§push(§§pop());
                                       if(_loc4_ || Boolean(_loc3_))
                                       {
                                          _loc2_ = §§pop();
                                          addr182:
                                          if(!(_loc5_ && Boolean(_loc1_)))
                                          {
                                             this.itemName.text = _loc2_;
                                             if(!(_loc5_ && Boolean(this)))
                                             {
                                                §§push(ResourceManager.getInstance());
                                             }
                                          }
                                          §§push(this.reward1);
                                          if(_loc4_ || Boolean(_loc2_))
                                          {
                                             §§pop().toolTip = StringUtil.substitute(ResourceManager.getInstance().getString(String("rcl.tooltips.emergencyLayer"),String("rcl.tooltips.emergencyLayer.rewardOutput")),this._data.rewardAmount.toString());
                                             if(!_loc5_)
                                             {
                                                addr209:
                                                §§push(this.reward1);
                                             }
                                          }
                                          §§pop().data = this._data.efficiencyProgressVo;
                                          if(_loc4_ || Boolean(_loc2_))
                                          {
                                          }
                                       }
                                       addr144:
                                       _loc3_ = §§pop();
                                       addr171:
                                       if(!_loc5_)
                                       {
                                          §§push(StringUtil.substitute(_loc3_,this._data.rewardAmount.toString(),_loc2_));
                                          if(_loc4_ || Boolean(_loc2_))
                                          {
                                             addr162:
                                             §§push(§§pop());
                                          }
                                       }
                                       this.rewardImageGroup.toolTip = _loc3_;
                                       if(_loc4_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr182);
                                       }
                                       §§goto(addr209);
                                    }
                                    addr163:
                                    _loc3_ = §§pop();
                                    if(_loc4_ || Boolean(_loc2_))
                                    {
                                       §§goto(addr171);
                                    }
                                 }
                                 §§push(§§pop().getString(String("rcl.tooltips.emergencyLayer"),String("rcl.tooltips.emergencyLayer.onSuccessReward")));
                                 if(_loc5_)
                                 {
                                 }
                                 §§goto(addr163);
                              }
                           }
                        }
                     }
                     §§push(§§pop());
                     if(!_loc5_)
                     {
                        §§goto(addr144);
                     }
                     §§goto(addr162);
                  }
                  §§push(this.reward2);
                  if(!_loc5_)
                  {
                     §§pop().toolTip = StringUtil.substitute(ResourceManager.getInstance().getString(String("rcl.tooltips.emergencyLayer"),String("rcl.tooltips.emergencyLayer.rewardType")),_loc2_);
                     if(_loc5_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr255:
                  §§pop().data = this._data.luckProgressVo;
               }
            }
            return;
         }
         §§goto(addr255);
         §§push(this.reward2);
      }
      
      private function _SideRewardComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr70);
         }
         _loc1_.top = 60;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._SideRewardComponent_BriskImageDynaLib1_c(),this._SideRewardComponent_Group3_i(),this._SideRewardComponent_VGroup1_c()];
            if(!_loc2_)
            {
               §§goto(addr70);
            }
            §§goto(addr75);
         }
         addr70:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr75:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _SideRewardComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "bg_blue_reward";
               if(_loc3_)
               {
               }
               §§goto(addr69);
            }
            _loc1_.width = 218;
            if(!_loc2_)
            {
               _loc1_.height = 236;
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr69);
            }
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SideRewardComponent_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.top = 15;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._SideRewardComponent_Group4_c(),this._SideRewardComponent_BriskImageDynaLib5_c()];
                  if(!_loc2_)
                  {
                     _loc1_.id = "rewardImageGroup";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  addr73:
                  this.rewardImageGroup = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr84);
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr73);
            }
         }
         BindingManager.executeBindings(this,"rewardImageGroup",this.rewardImageGroup);
         addr84:
         return _loc1_;
      }
      
      private function _SideRewardComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._SideRewardComponent_Group5_c(),this._SideRewardComponent_BriskImageDynaLib3_c(),this._SideRewardComponent_BriskImageDynaLib4_i()];
               if(_loc2_ && _loc2_)
               {
               }
               addr65:
               _loc1_.document = this;
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               §§goto(addr65);
            }
         }
         addr68:
         return _loc1_;
      }
      
      private function _SideRewardComponent_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.bottom = -21;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.width = 106;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr83:
                  _loc1_.document = this;
               }
            }
            §§goto(addr86);
         }
         _loc1_.mxmlContent = [this._SideRewardComponent_BriskImageDynaLib2_c(),this._SideRewardComponent_LocaLabel1_i()];
         if(_loc3_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr83);
               }
            }
         }
         addr86:
         return _loc1_;
      }
      
      private function _SideRewardComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "architect_postit_price";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.width = 106;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr63);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr63);
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SideRewardComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.width = 106;
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.verticalCenter = 2;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.styleName = "emergencyRewardName";
                        if(_loc3_ || _loc3_)
                        {
                        }
                        addr104:
                        BindingManager.executeBindings(this,"itemName",this.itemName);
                     }
                     §§goto(addr110);
                  }
               }
               §§goto(addr77);
            }
            _loc1_.id = "itemName";
            if(_loc2_)
            {
            }
            §§goto(addr104);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr77:
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
                  addr94:
                  this.itemName = _loc1_;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr104);
                  }
               }
               addr110:
               return _loc1_;
            }
            §§goto(addr104);
         }
         §§goto(addr94);
      }
      
      private function _SideRewardComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.dynaBmpSourceName = "ressource_cardboard_small";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr53:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  addr63:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _SideRewardComponent_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "60022_5";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc3_)
                     {
                     }
                     addr94:
                     BindingManager.executeBindings(this,"rewardImage",this.rewardImage);
                  }
               }
               addr79:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr94);
               }
               this.rewardImage = _loc1_;
               if(!_loc2_)
               {
                  §§goto(addr94);
               }
            }
            §§goto(addr100);
         }
         _loc1_.id = "rewardImage";
         if(_loc3_ || _loc3_)
         {
            §§goto(addr79);
         }
         addr100:
         return _loc1_;
      }
      
      private function _SideRewardComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "postit_tape_top";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr72);
               }
            }
            addr69:
            _loc1_.document = this;
            §§goto(addr72);
         }
         _loc1_.top = -7;
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr72:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _SideRewardComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.bottom = 77;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.paddingLeft = 20;
                  if(!_loc3_)
                  {
                     _loc1_.paddingRight = 20;
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.gap = 3;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
            }
            _loc1_.mxmlContent = [this._SideRewardComponent_HGroup1_c(),this._SideRewardComponent_HGroup2_c(),this._SideRewardComponent_HGroup3_c()];
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr89);
            }
         }
         addr89:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SideRewardComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._SideRewardComponent_Group6_c(),this._SideRewardComponent_ProgressThresholdIndicator1_i()];
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr72);
            }
         }
         addr72:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SideRewardComponent_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.width = 28;
            if(_loc3_)
            {
               _loc1_.height = 24;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            _loc1_.mxmlContent = [this._SideRewardComponent_BriskImageDynaLib6_c()];
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr74);
            }
         }
         _loc1_.document = this;
         addr74:
         return _loc1_;
      }
      
      private function _SideRewardComponent_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "icon_rewardsize";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr76);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr76);
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _SideRewardComponent_ProgressThresholdIndicator1_i() : ProgressThresholdIndicator
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ProgressThresholdIndicator = new ProgressThresholdIndicator();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.id = "reward1";
         if(_loc2_)
         {
            addr41:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  addr68:
                  BindingManager.executeBindings(this,"reward1",this.reward1);
               }
               §§goto(addr74);
            }
            this.reward1 = _loc1_;
            if(_loc2_)
            {
               §§goto(addr68);
            }
            §§goto(addr74);
         }
         addr74:
         return _loc1_;
      }
      
      private function _SideRewardComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               addr63:
               _loc1_.document = this;
            }
            §§goto(addr66);
         }
         _loc1_.mxmlContent = [this._SideRewardComponent_Group7_c(),this._SideRewardComponent_ProgressThresholdIndicator2_i()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr63);
               }
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _SideRewardComponent_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 28;
            if(!_loc2_)
            {
               _loc1_.height = 24;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr71);
         }
         _loc1_.mxmlContent = [this._SideRewardComponent_BriskImageDynaLib7_c()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  addr71:
                  _loc1_.document = this;
                  §§goto(addr74);
               }
            }
         }
         addr74:
         return _loc1_;
      }
      
      private function _SideRewardComponent_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "icon_rewardsize2";
               if(_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc3_)
         {
            §§goto(addr63);
         }
         addr63:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _SideRewardComponent_ProgressThresholdIndicator2_i() : ProgressThresholdIndicator
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ProgressThresholdIndicator = new ProgressThresholdIndicator();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "reward2";
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr84);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
            }
            this.reward2 = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"reward2",this.reward2);
         addr84:
         return _loc1_;
      }
      
      private function _SideRewardComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._SideRewardComponent_Group8_c(),this._SideRewardComponent_ProgressThresholdIndicator3_i()];
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _SideRewardComponent_Group8_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 28;
            if(!_loc3_)
            {
               _loc1_.height = 24;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._SideRewardComponent_BriskImageDynaLib8_c()];
                  if(!(_loc3_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         _loc1_.document = this;
         addr68:
         return _loc1_;
      }
      
      private function _SideRewardComponent_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "icon_rewardsize3";
               if(!_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr77);
            }
            _loc1_.visible = false;
            if(_loc2_)
            {
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _SideRewardComponent_ProgressThresholdIndicator3_i() : ProgressThresholdIndicator
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ProgressThresholdIndicator = new ProgressThresholdIndicator();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.visible = false;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "reward3";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                     addr79:
                     this.reward3 = _loc1_;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr95);
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr79);
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"reward3",this.reward3);
         addr95:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get itemName() : LocaLabel
      {
         return this._1177331774itemName;
      }
      
      public function set itemName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1177331774itemName;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1177331774itemName = param1;
                  if(!_loc3_)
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
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemName",_loc2_,param1));
         addr51:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr63);
         }
         this._1100650210reward1 = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"reward1",_loc2_,param1));
         addr63:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1100650211reward2 = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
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
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"reward3",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardImage() : BriskImageDynaLib
      {
         return this._878022508rewardImage;
      }
      
      public function set rewardImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._878022508rewardImage;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._878022508rewardImage = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardImage",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardImageGroup() : Group
      {
         return this._97174925rewardImageGroup;
      }
      
      public function set rewardImageGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._97174925rewardImageGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr43:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardImageGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._97174925rewardImageGroup = param1;
         if(!_loc4_)
         {
            §§goto(addr43);
         }
         §§goto(addr54);
      }
   }
}

