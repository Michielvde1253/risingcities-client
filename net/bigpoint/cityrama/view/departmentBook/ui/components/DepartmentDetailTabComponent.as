package net.bigpoint.cityrama.view.departmentBook.ui.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.departmentBook.vo.DepartmentProfessionalListVo;
   import net.bigpoint.cityrama.model.departmentBook.vo.DepartmentSecurityBarVo;
   import net.bigpoint.cityrama.model.detailViews.vo.DepartmentDetailViewVo;
   import net.bigpoint.cityrama.model.residentialBook.vo.UpgradeProgressVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.departmentBook.ui.skins.DepartmentSecurityBarSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ResidentialHeaderComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class DepartmentDetailTabComponent extends Group
   {
      private var _1415215337evaluationHeader:ResidentialHeaderComponent;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _2112922897polaroidImage:BriskImageDynaLib;
      
      private var _1795991707professionalList:DepartmentSlotComponent;
      
      private var _1296646151rangeBarComponent:DepartmentSecurityBarComponent;
      
      private var _2007548268upgradeProgressComponent:InfraUpgradeProgressComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:DepartmentDetailViewVo;
      
      private var _isDirty:Boolean;
      
      private var _departmentName:String = "";
      
      public function DepartmentDetailTabComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(_loc2_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_ && _loc1_)
               {
               }
               addr68:
               this.mxmlContent = [this._DepartmentDetailTabComponent_HGroup1_c(),this._DepartmentDetailTabComponent_Group2_c()];
            }
            §§goto(addr75);
         }
         this.percentWidth = 100;
         if(_loc2_)
         {
            this.percentHeight = 100;
            if(_loc1_)
            {
            }
            addr75:
            return;
         }
         §§goto(addr68);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && Boolean(param1))
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      public function set data(param1:DepartmentDetailViewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
                  this._isDirty = true;
                  if(_loc3_)
                  {
                     this._data = param1;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr53);
         }
         invalidateProperties();
         addr53:
      }
      
      private function get departmentName() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._departmentName);
            if(!_loc2_)
            {
               §§push(§§pop() == "");
               if(_loc1_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§pop();
                        if(_loc1_ || _loc1_)
                        {
                           §§push(Boolean(this._data));
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               addr77:
               §§push(this._departmentName);
            }
            return §§pop();
         }
         §§push(this);
         §§push(LocaUtils);
         §§push("rcl.playfielditems.name");
         §§push("rcl.playfielditems.name.");
         if(!_loc2_)
         {
            §§push(§§pop() + this._data.localeId);
         }
         §§pop()._departmentName = §§pop().getString(§§pop(),§§pop());
         §§goto(addr77);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.commitProperties();
            if(_loc1_)
            {
            }
            §§goto(addr61);
         }
         §§push(Boolean(this._data));
         if(_loc2_ || _loc2_)
         {
            if(§§pop())
            {
               if(!(_loc1_ && _loc2_))
               {
                  §§pop();
                  if(!_loc1_)
                  {
                     addr61:
                     §§goto(addr66);
                  }
                  §§goto(addr69);
               }
            }
            addr66:
            §§push(this._isDirty);
            if(!_loc1_)
            {
               addr65:
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(_loc2_)
               {
                  addr69:
                  this._isDirty = false;
                  if(!_loc1_)
                  {
                     this.fillContent();
                  }
               }
            }
            return;
         }
         §§goto(addr65);
      }
      
      private function fillContent() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this.flavourText);
            §§push(LocaUtils);
            §§push("rcl.booklayer.departmentBook");
            if(_loc2_)
            {
               §§goto(addr43);
            }
            §§push("rcl.booklayer.departmentBook.flavortext_");
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(§§pop() + this._data.localeId);
            }
            §§goto(addr43);
         }
         this.initSecurityProgress(this._data);
         if(_loc2_ || Boolean(this))
         {
            addr43:
            §§push("");
            if(_loc2_)
            {
               §§push(§§pop() + §§pop());
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            if(!(_loc1_ && Boolean(this)))
            {
               this.evaluationHeader.text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.currentUpgrade",[this._data.upgradeCurrentLevel]);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(this.polaroidImage);
                  if(!_loc1_)
                  {
                     §§goto(addr180);
                  }
                  §§push(LocaUtils);
                  §§push("rcl.playfielditems.name");
                  §§push("rcl.playfielditems.name.");
                  if(_loc2_ || _loc2_)
                  {
                     §§push(§§pop() + this._data.localeId);
                  }
                  §§pop().toolTip = §§pop().getString(§§pop(),§§pop());
                  if(_loc2_ || _loc1_)
                  {
                  }
               }
            }
            this.initUpgradeProgress();
            if(_loc2_ || _loc1_)
            {
            }
            this.initProfessionalList(this._data);
            §§goto(addr180);
         }
         addr180:
         §§push("department_");
         if(_loc2_)
         {
            §§push(this._data);
            if(_loc2_)
            {
               §§push(§§pop() + §§pop().gfxId);
               if(_loc2_ || Boolean(this))
               {
                  addr115:
                  §§push("_level");
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(§§pop() + §§pop());
                     if(_loc2_)
                     {
                        §§push(this._data);
                     }
                  }
                  §§push(§§pop() + §§pop());
               }
            }
            §§push(§§pop() + §§pop().upgradeCurrentLevel);
            if(!_loc1_)
            {
               §§goto(addr115);
               §§push("_big");
            }
         }
         §§pop().dynaBmpSourceName = §§pop();
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(this.polaroidImage);
         }
      }
      
      private function initProfessionalList(param1:DepartmentDetailViewVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:DepartmentProfessionalListVo = new DepartmentProfessionalListVo();
         if(_loc4_)
         {
            _loc2_.flavourText = LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.slots",[param1.currentSlots,param1.maxSlots]);
            if(_loc4_ || Boolean(param1))
            {
               _loc2_.professionalSlots = param1.professionalList;
               if(!_loc3_)
               {
                  _loc2_.headerIconImg = this._data.headerIcon;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr83);
            }
            §§goto(addr75);
         }
         _loc2_.headerIconLib = "gui_popups_emergencyBook";
         if(!(_loc3_ && Boolean(param1)))
         {
            addr75:
            _loc2_.headerText = LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.header_170011");
            if(_loc3_)
            {
            }
            §§goto(addr83);
         }
         addr83:
         this.professionalList.data = _loc2_;
      }
      
      private function initSecurityProgress(param1:DepartmentDetailViewVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.rangeBarComponent);
            if(!(_loc3_ && Boolean(this)))
            {
               §§pop().data = new DepartmentSecurityBarVo(param1.attributePoints,param1.maxAttributePoints,param1.type,param1.departmentGfxId,param1.configSecurityGrades,param1.thresholds,param1.buildingSizeX,param1.buildingSizeY);
               if(_loc3_)
               {
               }
               §§goto(addr87);
            }
            addr86:
            §§pop().toolTip = LocaUtils.getString("rcl.tooltips.departmentBook","rcl.tooltips.departmentBook.radiusBar",[this.departmentName]);
            §§goto(addr87);
         }
         §§push(this.rangeBarComponent);
         if(!_loc3_)
         {
            §§push(LocaUtils.getString("rcl.booklayer.departmentBook","rcl.booklayer.departmentBook.securityArea"));
            if(_loc2_ || _loc3_)
            {
               §§pop().label = §§pop();
               if(!_loc3_)
               {
                  §§push(this.rangeBarComponent);
               }
               addr87:
               return;
            }
         }
         §§goto(addr86);
      }
      
      private function initUpgradeProgress() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:UpgradeProgressVo = new UpgradeProgressVo();
         if(_loc3_ || _loc3_)
         {
            _loc1_.currentProgress = this._data.emergencyCount;
            if(_loc4_)
            {
            }
            §§goto(addr265);
         }
         _loc1_.hasEnoughMoney = this._data.hasEnoughDD;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            _loc1_.neededProgress = this._data.upgradeCountTotal;
            if(!_loc4_)
            {
               _loc1_.price = this._data.upgradePrice;
               if(!(_loc4_ && _loc3_))
               {
                  _loc1_.upgradeCurrentLevel = this._data.upgradeCurrentLevel;
                  if(_loc3_)
                  {
                     _loc1_.upgradeMaxLevel = this._data.upgradeMaxLevel;
                     if(!_loc4_)
                     {
                        _loc1_.upgradeNextLevel = this._data.upgradeNextLevel;
                        if(_loc3_ || _loc3_)
                        {
                           _loc1_.instaFinishRCCost = this._data.upgradeInstaFinishRCCost;
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              _loc1_.userRCStock = this._data.userRcStock;
                              if(_loc3_)
                              {
                              }
                              addr304:
                              §§push(this.upgradeProgressComponent);
                              if(_loc3_)
                              {
                                 addr309:
                                 §§pop().instaBuyButton.removeEventListener(MouseEvent.MOUSE_OUT,this.handleUpgradeMouseOut);
                                 if(_loc3_ || Boolean(_loc1_))
                                 {
                                 }
                              }
                              §§goto(addr342);
                           }
                           §§push(this.upgradeProgressComponent);
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              §§goto(addr330);
                           }
                           §§goto(addr342);
                        }
                     }
                     §§push(this.upgradeProgressComponent);
                     if(!_loc4_)
                     {
                        §§pop().data = _loc1_;
                        if(!_loc4_)
                        {
                           §§push(this._data);
                           if(_loc3_ || Boolean(_loc2_))
                           {
                              §§push(§§pop().nextDepartmentDetail);
                              if(_loc3_ || Boolean(_loc2_))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§push(this._data);
                                       if(_loc3_)
                                       {
                                          §§push(§§pop().upgradeReady);
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             §§push(§§pop());
                                             if(_loc4_ && Boolean(_loc1_))
                                             {
                                             }
                                             addr195:
                                             if(§§pop())
                                             {
                                                if(_loc4_)
                                                {
                                                }
                                             }
                                             §§goto(addr284);
                                          }
                                          if(§§pop())
                                          {
                                             if(!(_loc4_ && Boolean(this)))
                                             {
                                                §§pop();
                                                if(_loc3_ || Boolean(_loc2_))
                                                {
                                                   §§push(this._data);
                                                   if(!(_loc4_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(§§pop().nextDepartmentDetail);
                                                   }
                                                }
                                                addr265:
                                                §§push(this.upgradeProgressComponent);
                                                if(!_loc4_)
                                                {
                                                   §§push(§§pop().upgradeButton);
                                                   if(!(_loc4_ && _loc3_))
                                                   {
                                                      §§pop().addEventListener(MouseEvent.MOUSE_OUT,this.handleUpgradeMouseOut);
                                                      if(_loc3_)
                                                      {
                                                         addr284:
                                                      }
                                                   }
                                                   §§goto(addr348);
                                                }
                                                else
                                                {
                                                   addr330:
                                                   §§push(§§pop().upgradeButton);
                                                   if(_loc3_)
                                                   {
                                                      §§pop().removeEventListener(MouseEvent.MOUSE_OVER,this.handleUpgradeMouseOver);
                                                      if(_loc3_)
                                                      {
                                                         addr342:
                                                         §§push(this.upgradeProgressComponent.upgradeButton);
                                                      }
                                                      §§goto(addr348);
                                                   }
                                                }
                                                §§pop().removeEventListener(MouseEvent.MOUSE_OUT,this.handleUpgradeMouseOut);
                                                addr348:
                                                §§goto(addr350);
                                             }
                                          }
                                          §§goto(addr195);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(this.upgradeProgressComponent);
                                    if(_loc3_)
                                    {
                                       §§push(§§pop().instaBuyButton);
                                       if(_loc3_ || _loc3_)
                                       {
                                          addr297:
                                          §§pop().removeEventListener(MouseEvent.MOUSE_OVER,this.handleUpgradeMouseOver);
                                          if(!_loc4_)
                                          {
                                             §§goto(addr304);
                                          }
                                       }
                                       §§goto(addr309);
                                    }
                                 }
                                 §§goto(addr309);
                              }
                              §§goto(addr195);
                              §§push(§§pop());
                           }
                           addr350:
                           §§push(this._data.upgradeCountTotal);
                           if(!(_loc4_ && Boolean(_loc1_)))
                           {
                              §§push(§§pop() - this._data.emergencyCount);
                           }
                           var _loc2_:int = §§pop();
                           if(_loc3_ || _loc3_)
                           {
                              this.upgradeProgressComponent.upgradeButton.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.upgradeButton");
                           }
                           return;
                        }
                        addr241:
                        §§push(this.upgradeProgressComponent);
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(§§pop().instaBuyButton);
                           if(!_loc4_)
                           {
                              addr253:
                              §§pop().addEventListener(MouseEvent.MOUSE_OUT,this.handleUpgradeMouseOut);
                              if(_loc3_ || _loc3_)
                              {
                                 §§goto(addr265);
                              }
                           }
                           else
                           {
                              §§goto(addr297);
                           }
                        }
                        §§goto(addr309);
                     }
                  }
                  §§goto(addr342);
               }
               §§push(this.upgradeProgressComponent);
               if(!_loc4_)
               {
                  §§push(§§pop().instaBuyButton);
                  if(!(_loc4_ && Boolean(_loc1_)))
                  {
                     §§pop().addEventListener(MouseEvent.MOUSE_OVER,this.handleUpgradeMouseOver);
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr253);
               }
               §§goto(addr309);
            }
            §§goto(addr348);
         }
         §§push(this.upgradeProgressComponent);
         if(_loc3_ || Boolean(this))
         {
            §§push(§§pop().upgradeButton);
            if(_loc3_ || Boolean(this))
            {
               §§pop().addEventListener(MouseEvent.MOUSE_OVER,this.handleUpgradeMouseOver);
               if(_loc3_)
               {
                  §§goto(addr241);
               }
               §§goto(addr342);
            }
            §§goto(addr265);
         }
         §§goto(addr309);
      }
      
      private function handleUpgradeMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._isDirty = true;
            if(_loc2_)
            {
               invalidateProperties();
            }
         }
      }
      
      private function handleUpgradeMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            §§push(this.polaroidImage);
            §§push("department_");
            if(!_loc3_)
            {
               §§push(this._data);
               if(_loc2_)
               {
                  §§push(§§pop() + §§pop().gfxId);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr61);
               }
               §§goto(addr55);
            }
            §§push("_level");
            if(_loc2_)
            {
               §§push(§§pop() + §§pop());
               if(!_loc3_)
               {
                  addr55:
                  §§push(§§pop() + §§pop().upgradeNextLevel);
                  if(!_loc3_)
                  {
                     addr59:
                     §§push(§§pop() + "_big");
                  }
                  addr61:
                  §§pop().dynaBmpSourceName = §§pop();
                  if(_loc2_)
                  {
                  }
                  return;
                  §§push(this._data);
               }
            }
            §§goto(addr59);
         }
         this.initProfessionalList(this._data.nextDepartmentDetail);
         if(_loc2_)
         {
            this.initSecurityProgress(this._data.nextDepartmentDetail);
         }
         §§goto(addr61);
      }
      
      private function _DepartmentDetailTabComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 90;
            if(!_loc2_)
            {
               _loc1_.height = 40;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc2_)
                  {
                     _loc1_.top = -20;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr91:
                     if(!_loc1_.document)
                     {
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
                  §§goto(addr104);
               }
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr104);
            }
         }
         _loc1_.mxmlContent = [this._DepartmentDetailTabComponent_LocaLabel1_i()];
         if(!_loc2_)
         {
            §§goto(addr91);
         }
         addr104:
         return _loc1_;
      }
      
      private function _DepartmentDetailTabComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "flavorText";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc3_ && _loc3_)
               {
               }
               addr88:
               this.flavourText = _loc1_;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr104);
            }
            BindingManager.executeBindings(this,"flavourText",this.flavourText);
            §§goto(addr104);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.id = "flavourText";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _DepartmentDetailTabComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 98;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.height = 315;
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.top = 20;
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.mxmlContent = [this._DepartmentDetailTabComponent_Group3_c(),this._DepartmentDetailTabComponent_Group5_c()];
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  §§goto(addr96);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr96);
            }
         }
         _loc1_.document = this;
         addr96:
         return _loc1_;
      }
      
      private function _DepartmentDetailTabComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 500;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               §§goto(addr77);
            }
            §§goto(addr64);
         }
         _loc1_.right = 0;
         if(_loc3_ || _loc3_)
         {
            addr64:
            _loc1_.mxmlContent = [this._DepartmentDetailTabComponent_BriskImageDynaLib1_c(),this._DepartmentDetailTabComponent_BriskMCDynaLib1_c(),this._DepartmentDetailTabComponent_DepartmentSlotComponent1_i(),this._DepartmentDetailTabComponent_Group4_c()];
            if(_loc3_)
            {
               §§goto(addr77);
            }
            addr77:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr82:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr82);
      }
      
      private function _DepartmentDetailTabComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quadrillepaper_quer";
               if(_loc3_)
               {
                  _loc1_.right = 0;
                  if(!_loc2_)
                  {
                     _loc1_.top = 0;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  addr64:
                  _loc1_.document = this;
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr64);
               }
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentDetailTabComponent_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.top = -5;
               if(_loc2_)
               {
               }
            }
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr78:
               _loc1_.document = this;
            }
            §§goto(addr81);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr78);
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _DepartmentDetailTabComponent_DepartmentSlotComponent1_i() : DepartmentSlotComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DepartmentSlotComponent = new DepartmentSlotComponent();
         if(!_loc3_)
         {
            _loc1_.top = 16;
            if(_loc2_)
            {
               _loc1_.height = 234;
               if(_loc3_)
               {
               }
            }
            _loc1_.width = 493;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "professionalList";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr89);
         }
         this.professionalList = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"professionalList",this.professionalList);
         }
         addr89:
         return _loc1_;
      }
      
      private function _DepartmentDetailTabComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.bottom = -4;
         if(!_loc2_)
         {
            _loc1_.right = -10;
            if(_loc3_)
            {
            }
            §§goto(addr71);
         }
         _loc1_.mxmlContent = [this._DepartmentDetailTabComponent_DepartmentSecurityBarComponent1_i()];
         if(_loc3_ || Boolean(this))
         {
            addr71:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr81);
               }
            }
            §§goto(addr81);
         }
         addr81:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _DepartmentDetailTabComponent_DepartmentSecurityBarComponent1_i() : DepartmentSecurityBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DepartmentSecurityBarComponent = new DepartmentSecurityBarComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.setStyle("skinClass",DepartmentSecurityBarSkin);
               if(_loc2_)
               {
                  _loc1_.id = "rangeBarComponent";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               addr74:
               this.rangeBarComponent = _loc1_;
               if(!(_loc3_ && _loc2_))
               {
                  BindingManager.executeBindings(this,"rangeBarComponent",this.rangeBarComponent);
               }
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr74);
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentDetailTabComponent_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 210;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.left = 0;
                  if(_loc2_)
                  {
                  }
                  addr65:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr73);
            }
            _loc1_.mxmlContent = [this._DepartmentDetailTabComponent_Group6_c(),this._DepartmentDetailTabComponent_StickyNoteComponent1_c(),this._DepartmentDetailTabComponent_BriskMCDynaLib3_c()];
            if(_loc3_)
            {
               §§goto(addr65);
            }
         }
         _loc1_.document = this;
         addr73:
         return _loc1_;
      }
      
      private function _DepartmentDetailTabComponent_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.bottom = -8;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._DepartmentDetailTabComponent_BriskImageDynaLib2_i(),this._DepartmentDetailTabComponent_BriskMCDynaLib2_c()];
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _DepartmentDetailTabComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaLibName = "gui_popups_emergencyBook";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  addr83:
                  this.polaroidImage = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr99);
               }
            }
            addr93:
            BindingManager.executeBindings(this,"polaroidImage",this.polaroidImage);
            §§goto(addr99);
         }
         _loc1_.id = "polaroidImage";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               addr99:
               return _loc1_;
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr83);
         }
         §§goto(addr93);
      }
      
      private function _DepartmentDetailTabComponent_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(!_loc2_)
               {
                  _loc1_.height = 25;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr74:
                  _loc1_.width = 140;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr87);
               }
               §§goto(addr79);
            }
            _loc1_.top = -12;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  §§goto(addr74);
               }
            }
            addr79:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr87:
            return _loc1_;
         }
         _loc1_.document = this;
         §§goto(addr74);
      }
      
      private function _DepartmentDetailTabComponent_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc3_)
         {
            _loc1_.height = 128;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
               addr66:
               _loc1_.document = this;
               §§goto(addr69);
            }
         }
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._DepartmentDetailTabComponent_Array8_c);
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr69:
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      private function _DepartmentDetailTabComponent_Array8_c() : Array
      {
         return [this._DepartmentDetailTabComponent_VGroup1_c()];
      }
      
      private function _DepartmentDetailTabComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._DepartmentDetailTabComponent_ResidentialHeaderComponent1_i(),this._DepartmentDetailTabComponent_InfraUpgradeProgressComponent1_i()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr65);
            }
         }
         _loc1_.document = this;
         addr65:
         return _loc1_;
      }
      
      private function _DepartmentDetailTabComponent_ResidentialHeaderComponent1_i() : ResidentialHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ResidentialHeaderComponent = new ResidentialHeaderComponent();
         if(!_loc3_)
         {
            _loc1_.id = "evaluationHeader";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr53:
               this.evaluationHeader = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr64);
            }
            §§goto(addr58);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr53);
         }
         addr58:
         BindingManager.executeBindings(this,"evaluationHeader",this.evaluationHeader);
         addr64:
         return _loc1_;
      }
      
      private function _DepartmentDetailTabComponent_InfraUpgradeProgressComponent1_i() : InfraUpgradeProgressComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfraUpgradeProgressComponent = new InfraUpgradeProgressComponent();
         if(_loc3_ || _loc3_)
         {
            _loc1_.id = "upgradeProgressComponent";
            if(_loc3_)
            {
            }
            addr64:
            BindingManager.executeBindings(this,"upgradeProgressComponent",this.upgradeProgressComponent);
            §§goto(addr70);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr70:
               return _loc1_;
            }
            §§goto(addr64);
         }
         this.upgradeProgressComponent = _loc1_;
         if(_loc2_)
         {
         }
         §§goto(addr64);
      }
      
      private function _DepartmentDetailTabComponent_BriskMCDynaLib3_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.top = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr73:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(!_loc3_)
               {
                  §§goto(addr73);
               }
            }
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get evaluationHeader() : ResidentialHeaderComponent
      {
         return this._1415215337evaluationHeader;
      }
      
      public function set evaluationHeader(param1:ResidentialHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1415215337evaluationHeader;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1415215337evaluationHeader = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"evaluationHeader",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._800887486flavourText;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._800887486flavourText = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get polaroidImage() : BriskImageDynaLib
      {
         return this._2112922897polaroidImage;
      }
      
      public function set polaroidImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2112922897polaroidImage;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidImage",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._2112922897polaroidImage = param1;
         if(!_loc4_)
         {
            §§goto(addr53);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get professionalList() : DepartmentSlotComponent
      {
         return this._1795991707professionalList;
      }
      
      public function set professionalList(param1:DepartmentSlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1795991707professionalList;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1795991707professionalList = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"professionalList",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rangeBarComponent() : DepartmentSecurityBarComponent
      {
         return this._1296646151rangeBarComponent;
      }
      
      public function set rangeBarComponent(param1:DepartmentSecurityBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1296646151rangeBarComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1296646151rangeBarComponent = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rangeBarComponent",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get upgradeProgressComponent() : InfraUpgradeProgressComponent
      {
         return this._2007548268upgradeProgressComponent;
      }
      
      public function set upgradeProgressComponent(param1:InfraUpgradeProgressComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2007548268upgradeProgressComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._2007548268upgradeProgressComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"upgradeProgressComponent",_loc2_,param1));
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr42);
            }
         }
         addr50:
      }
   }
}

