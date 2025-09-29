package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation
{
   import mx.binding.BindingManager;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.mastery.MasteryBonusVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ProgressBarComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.AbstractUIInfolayerComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.InfolayerMasteryRewardItemRenderer;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components.skins.ImprovementEfficiencyListSkin;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.AbstractUIInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.MasteryChallengeUiInfolayerComponentVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class MasteryCallengeUiInfolayerComponent extends AbstractUIInfolayerComponent
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         _skinParts = {
            "backgroundGroup":true,
            "topInformation":true,
            "header":true,
            "headerIcon":true,
            "contentGroup":false
         };
      }
      
      private var _630498871challengeCompletedGroup:VGroup;
      
      private var _634597036challengeCompletedLabel:LocaLabel;
      
      private var _1251091353challengeDescription:LocaLabel;
      
      private var _1426521085challengeRunningGroup:VGroup;
      
      private var _1131509414progressBar:ProgressBarComponent;
      
      private var _1690977389rewardList:List;
      
      private var _1516824rewardsHeadline:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _implementationData:MasteryChallengeUiInfolayerComponentVo;
      
      public function MasteryCallengeUiInfolayerComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ || Boolean(this))
               {
                  this.maxWidth = 300;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr80);
               }
               this.minWidth = 160;
               if(_loc2_ && _loc1_)
               {
               }
               §§goto(addr75);
            }
         }
         this.maxHeight = 800;
         if(_loc1_)
         {
            this.mxmlContentFactory = new DeferredInstanceFromFunction(this._MasteryCallengeUiInfolayerComponent_Array1_c);
            if(!_loc2_)
            {
               addr75:
               this.addEventListener("creationComplete",this.___MasteryCallengeUiInfolayerComponent_AbstractUIInfolayerComponent1_creationComplete);
               §§goto(addr80);
            }
         }
         addr80:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr53);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc3_ && _loc2_))
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr53:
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
      
      override public function set data(param1:AbstractUIInfolayerContentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(!(param1 is MasteryChallengeUiInfolayerComponentVo))
            {
               throw new ArgumentError("Wrong VBo for this component use MasteryChallengeUiInfolayerComponentVo " + this);
            }
            if(!_loc2_)
            {
               this._implementationData = param1 as MasteryChallengeUiInfolayerComponentVo;
               if(!_loc2_)
               {
                  super.data = param1;
                  if(_loc2_)
                  {
                  }
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:ArrayCollection = null;
         var _loc2_:MasteryBonusVo = null;
         if(_loc5_ || Boolean(this))
         {
            if(_dirty)
            {
               if(!_loc6_)
               {
                  this.challengeDescription.text = this._implementationData.challengeDescription;
                  if(_loc5_ || _loc3_)
                  {
                     §§push(this.progressBar);
                     if(!(_loc6_ && Boolean(this)))
                     {
                        §§push(this._implementationData);
                        if(!_loc6_)
                        {
                           §§push(§§pop().currentValue);
                           if(_loc5_)
                           {
                              §§push(this._implementationData);
                              if(!_loc6_)
                              {
                                 §§push(§§pop().targetValue);
                                 if(!(_loc6_ && Boolean(_loc2_)))
                                 {
                                    §§push(§§pop() / §§pop());
                                    if(_loc6_)
                                    {
                                    }
                                    addr249:
                                    §§push(§§pop() + "/");
                                    if(!_loc6_)
                                    {
                                       §§push(this._implementationData);
                                       if(_loc5_)
                                       {
                                          §§push(§§pop().targetValue);
                                          if(!(_loc6_ && _loc3_))
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(_loc5_)
                                             {
                                                §§pop().label = §§pop();
                                                if(_loc6_ && _loc3_)
                                                {
                                                }
                                             }
                                             addr291:
                                             _loc1_ = new ArrayCollection();
                                             for each(_loc2_ in this._implementationData.rewards)
                                             {
                                                if(_loc5_ || Boolean(_loc2_))
                                                {
                                                   _loc1_.addItem(_loc2_);
                                                }
                                             }
                                             if(_loc5_ || Boolean(this))
                                             {
                                                this.rewardList.dataProvider = _loc1_;
                                             }
                                          }
                                       }
                                       else
                                       {
                                          addr247:
                                          §§push(§§pop().targetValue);
                                       }
                                       §§push(§§pop() + §§pop());
                                    }
                                    §§pop().label = §§pop();
                                    if(_loc6_)
                                    {
                                    }
                                    §§goto(addr291);
                                 }
                                 addr221:
                                 if(§§pop() <= §§pop())
                                 {
                                    §§push(this._implementationData);
                                 }
                                 §§push(§§pop().currentValue + "/");
                                 if(!_loc6_)
                                 {
                                    §§goto(addr247);
                                    §§push(this._implementationData);
                                 }
                                 §§goto(addr249);
                              }
                              addr220:
                              §§goto(addr221);
                              §§push(§§pop().targetValue);
                           }
                           §§pop().progress = §§pop();
                           if(!(_loc6_ && Boolean(this)))
                           {
                              §§push(this._implementationData);
                              if(_loc5_ || Boolean(_loc3_))
                              {
                                 if(§§pop().showProgressBarOverride)
                                 {
                                    if(_loc5_)
                                    {
                                    }
                                    addr108:
                                    var _loc3_:Boolean;
                                    this.challengeCompletedGroup.includeInLayout = _loc3_ = false;
                                    this.challengeCompletedGroup.visible = _loc3_;
                                    if(_loc5_)
                                    {
                                       §§push(this.progressBar);
                                       if(_loc5_)
                                       {
                                          §§push(this._implementationData);
                                          if(_loc6_ && Boolean(this))
                                          {
                                          }
                                       }
                                       else
                                       {
                                          addr211:
                                          §§push(this._implementationData);
                                          if(!_loc6_)
                                          {
                                             addr235:
                                             §§push(§§pop().currentValue);
                                             if(!_loc6_)
                                             {
                                                addr218:
                                                §§goto(addr220);
                                                §§push(this._implementationData);
                                             }
                                             §§goto(addr221);
                                             §§push(§§pop());
                                          }
                                       }
                                       §§goto(addr221);
                                    }
                                 }
                                 else
                                 {
                                    §§push(this._implementationData);
                                 }
                                 §§goto(addr291);
                              }
                              if(§§pop().currentValue != this._implementationData.targetValue)
                              {
                                 if(_loc6_)
                                 {
                                 }
                                 addr207:
                                 §§push(this.progressBar);
                                 if(!_loc6_)
                                 {
                                    §§goto(addr211);
                                 }
                              }
                              else
                              {
                                 this.challengeRunningGroup.visible = this.challengeRunningGroup.includeInLayout = false;
                                 if(_loc5_ || Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr291);
                           }
                           this.challengeRunningGroup.visible = this.challengeRunningGroup.includeInLayout = true;
                           if(_loc5_)
                           {
                              §§goto(addr108);
                           }
                           addr194:
                           this.challengeCompletedGroup.visible = this.challengeCompletedGroup.includeInLayout = false;
                           if(!_loc6_)
                           {
                              §§goto(addr207);
                           }
                           §§goto(addr291);
                        }
                        §§push(§§pop().targetValue);
                        if(_loc5_)
                        {
                           §§goto(addr249);
                        }
                        else
                        {
                           §§goto(addr218);
                        }
                     }
                     §§push(this._implementationData);
                     if(_loc5_ || Boolean(this))
                     {
                        §§push(§§pop().targetValue);
                        if(_loc5_)
                        {
                           §§goto(addr235);
                        }
                     }
                     §§goto(addr221);
                  }
                  addr284:
                  this.challengeCompletedLabel.text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.guiinfolayer.mastery.reward.falvor.done");
                  §§goto(addr291);
               }
               addr271:
               this.challengeCompletedGroup.visible = this.challengeCompletedGroup.includeInLayout = true;
               if(!_loc6_)
               {
                  §§goto(addr284);
               }
               §§goto(addr291);
            }
            super.commitProperties();
            return;
         }
         this.challengeRunningGroup.visible = this.challengeRunningGroup.includeInLayout = true;
         if(!_loc6_)
         {
            §§goto(addr194);
         }
         §§goto(addr271);
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.rewardsHeadline.text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.guiinfolayer.mastery.reward.header.capital");
         }
      }
      
      private function _MasteryCallengeUiInfolayerComponent_Array1_c() : Array
      {
         return [this._MasteryCallengeUiInfolayerComponent_VGroup1_c()];
      }
      
      private function _MasteryCallengeUiInfolayerComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.paddingLeft = 6;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.paddingRight = 6;
                     if(!_loc2_)
                     {
                        _loc1_.horizontalAlign = "center";
                        if(_loc3_ || _loc3_)
                        {
                           _loc1_.mxmlContent = [this._MasteryCallengeUiInfolayerComponent_VGroup2_i(),this._MasteryCallengeUiInfolayerComponent_VGroup3_i(),this._MasteryCallengeUiInfolayerComponent_HGroup2_c(),this._MasteryCallengeUiInfolayerComponent_HGroup3_c(),this._MasteryCallengeUiInfolayerComponent_List1_i()];
                           if(_loc2_)
                           {
                           }
                           §§goto(addr97);
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr97);
                  }
               }
            }
         }
         _loc1_.document = this;
         addr97:
         return _loc1_;
      }
      
      private function _MasteryCallengeUiInfolayerComponent_VGroup2_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._MasteryCallengeUiInfolayerComponent_LocaLabel1_i(),this._MasteryCallengeUiInfolayerComponent_HGroup1_c()];
               if(_loc2_ || _loc2_)
               {
                  _loc1_.id = "challengeRunningGroup";
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr103);
               }
            }
         }
         this.challengeRunningGroup = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            BindingManager.executeBindings(this,"challengeRunningGroup",this.challengeRunningGroup);
         }
         addr103:
         return _loc1_;
      }
      
      private function _MasteryCallengeUiInfolayerComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "infoLayerStatus";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!_loc2_)
                  {
                     _loc1_.id = "challengeDescription";
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
            }
            this.challengeDescription = _loc1_;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr105);
         }
         BindingManager.executeBindings(this,"challengeDescription",this.challengeDescription);
         addr105:
         return _loc1_;
      }
      
      private function _MasteryCallengeUiInfolayerComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            addr75:
            _loc1_.document = this;
            §§goto(addr78);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._MasteryCallengeUiInfolayerComponent_BriskImageDynaLib1_c(),this._MasteryCallengeUiInfolayerComponent_Group1_c(),this._MasteryCallengeUiInfolayerComponent_Group2_c()];
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            addr78:
            return _loc1_;
         }
         §§goto(addr75);
      }
      
      private function _MasteryCallengeUiInfolayerComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mastery_star";
               if(_loc3_ || _loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _MasteryCallengeUiInfolayerComponent_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.mxmlContent = [this._MasteryCallengeUiInfolayerComponent_ProgressBarComponent1_i()];
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr63);
         }
         _loc1_.document = this;
         addr63:
         return _loc1_;
      }
      
      private function _MasteryCallengeUiInfolayerComponent_ProgressBarComponent1_i() : ProgressBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ProgressBarComponent = new ProgressBarComponent();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.progress = 0.5;
               if(_loc2_)
               {
               }
               addr78:
               this.progressBar = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
            addr83:
            BindingManager.executeBindings(this,"progressBar",this.progressBar);
            §§goto(addr89);
         }
         _loc1_.id = "progressBar";
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  addr89:
                  return _loc1_;
               }
            }
            §§goto(addr78);
         }
         §§goto(addr83);
      }
      
      private function _MasteryCallengeUiInfolayerComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.width = 23;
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
         }
         return _loc1_;
      }
      
      private function _MasteryCallengeUiInfolayerComponent_VGroup3_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.height = 60;
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr116);
                  }
                  addr83:
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        addr100:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr116);
                  }
               }
               _loc1_.visible = false;
               if(_loc2_)
               {
                  _loc1_.includeInLayout = false;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.mxmlContent = [this._MasteryCallengeUiInfolayerComponent_LocaLabel2_i()];
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr83);
                  }
                  _loc1_.id = "challengeCompletedGroup";
                  if(_loc2_)
                  {
                     §§goto(addr83);
                  }
                  §§goto(addr100);
               }
               §§goto(addr116);
            }
            §§goto(addr110);
         }
         this.challengeCompletedGroup = _loc1_;
         if(!_loc3_)
         {
            addr110:
            BindingManager.executeBindings(this,"challengeCompletedGroup",this.challengeCompletedGroup);
            §§goto(addr116);
         }
         addr116:
         return _loc1_;
      }
      
      private function _MasteryCallengeUiInfolayerComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.maxWidth = 210;
               if(!_loc3_)
               {
                  _loc1_.maxDisplayedLines = 3;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.styleName = "infoLabel";
                     if(_loc2_)
                     {
                     }
                     addr93:
                     BindingManager.executeBindings(this,"challengeCompletedLabel",this.challengeCompletedLabel);
                  }
                  addr66:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr88:
                  this.challengeCompletedLabel = _loc1_;
                  if(_loc2_)
                  {
                     §§goto(addr93);
                  }
               }
               _loc1_.document = this;
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr88);
               }
               §§goto(addr93);
            }
            return _loc1_;
         }
         _loc1_.id = "challengeCompletedLabel";
         if(_loc2_ || _loc2_)
         {
            §§goto(addr66);
         }
         §§goto(addr93);
      }
      
      private function _MasteryCallengeUiInfolayerComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && _loc2_)
            {
            }
            _loc1_.mxmlContent = [this._MasteryCallengeUiInfolayerComponent_BriskImageDynaLib2_c()];
            §§goto(addr41);
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc3_)
         {
            §§goto(addr41);
         }
         addr41:
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         addr73:
         return _loc1_;
      }
      
      private function _MasteryCallengeUiInfolayerComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc3_ || _loc3_)
               {
               }
               addr64:
               _loc1_.document = this;
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr64);
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _MasteryCallengeUiInfolayerComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalAlign = "left";
               if(_loc2_)
               {
               }
               addr77:
               _loc1_.document = this;
               §§goto(addr80);
            }
            addr58:
            _loc1_.mxmlContent = [this._MasteryCallengeUiInfolayerComponent_BriskImageDynaLib3_c(),this._MasteryCallengeUiInfolayerComponent_LocaLabel3_i()];
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr80:
               return _loc1_;
            }
            §§goto(addr77);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc3_)
         {
            §§goto(addr58);
         }
         §§goto(addr77);
      }
      
      private function _MasteryCallengeUiInfolayerComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr50);
         }
         _loc1_.dynaBmpSourceName = "mastery_reward";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _MasteryCallengeUiInfolayerComponent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "expansionBlue";
            if(!_loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(!_loc3_)
               {
                  _loc1_.maxWidth = 170;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr84);
               }
               _loc1_.id = "rewardsHeadline";
               if(_loc3_)
               {
               }
               addr63:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr68:
                  this.rewardsHeadline = _loc1_;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr84);
            }
            BindingManager.executeBindings(this,"rewardsHeadline",this.rewardsHeadline);
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr63);
            }
            addr84:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _MasteryCallengeUiInfolayerComponent_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.itemRenderer = this._MasteryCallengeUiInfolayerComponent_ClassFactory1_c();
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.setStyle("skinClass",ImprovementEfficiencyListSkin);
                  if(_loc2_)
                  {
                  }
                  addr76:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               _loc1_.id = "rewardList";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        §§goto(addr76);
                     }
                  }
               }
            }
            this.rewardList = _loc1_;
            if(_loc3_)
            {
               BindingManager.executeBindings(this,"rewardList",this.rewardList);
            }
         }
         return _loc1_;
      }
      
      private function _MasteryCallengeUiInfolayerComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.generator = InfolayerMasteryRewardItemRenderer;
         }
         return _loc1_;
      }
      
      public function ___MasteryCallengeUiInfolayerComponent_AbstractUIInfolayerComponent1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get challengeCompletedGroup() : VGroup
      {
         return this._630498871challengeCompletedGroup;
      }
      
      public function set challengeCompletedGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._630498871challengeCompletedGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._630498871challengeCompletedGroup = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"challengeCompletedGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get challengeCompletedLabel() : LocaLabel
      {
         return this._634597036challengeCompletedLabel;
      }
      
      public function set challengeCompletedLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._634597036challengeCompletedLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"challengeCompletedLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._634597036challengeCompletedLabel = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get challengeDescription() : LocaLabel
      {
         return this._1251091353challengeDescription;
      }
      
      public function set challengeDescription(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1251091353challengeDescription;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1251091353challengeDescription = param1;
                  if(!_loc3_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"challengeDescription",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get challengeRunningGroup() : VGroup
      {
         return this._1426521085challengeRunningGroup;
      }
      
      public function set challengeRunningGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1426521085challengeRunningGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1426521085challengeRunningGroup = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"challengeRunningGroup",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : ProgressBarComponent
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:ProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1131509414progressBar;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1131509414progressBar = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardList() : List
      {
         return this._1690977389rewardList;
      }
      
      public function set rewardList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1690977389rewardList;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1690977389rewardList = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardList",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardsHeadline() : LocaLabel
      {
         return this._1516824rewardsHeadline;
      }
      
      public function set rewardsHeadline(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1516824rewardsHeadline;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardsHeadline",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1516824rewardsHeadline = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
   }
}

