package net.bigpoint.cityrama.view.departmentBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.residentialBook.vo.UpgradeProgressVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class InfraUpgradeProgressComponent extends Group
   {
      public static const UPGRADE_BUILDING:String = "UPGRADE_BUILDING";
      
      public static const INSTA_UPGRADE_BUILDING:String = "INSTA_UPGRADE_BUILDING";
      
      public static const OPEN_RC_REBUY:String = "OPEN_RC_REBUY";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || InfraUpgradeProgressComponent)
      {
         UPGRADE_BUILDING = "UPGRADE_BUILDING";
         if(_loc1_ || _loc2_)
         {
            INSTA_UPGRADE_BUILDING = "INSTA_UPGRADE_BUILDING";
            if(!(_loc2_ && _loc1_))
            {
               OPEN_RC_REBUY = "OPEN_RC_REBUY";
            }
         }
      }
      
      private var _936519491instaBuyButton:DynamicPlusButton;
      
      private var _746926070rcCostLabel:LocaLabel;
      
      private var _676505710upgradeButton:MultistateButton;
      
      private var _1844912971upgradeIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:UpgradeProgressVo;
      
      private var _dataIsDirty:Boolean;
      
      public function InfraUpgradeProgressComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr50);
         }
         mx_internal::_document = this;
         if(_loc1_ || Boolean(this))
         {
            this.mxmlContent = [this._InfraUpgradeProgressComponent_HGroup1_c()];
         }
         addr50:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr44);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr44:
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
      
      public function set data(param1:UpgradeProgressVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || Boolean(param1))
               {
                  this._data = param1;
                  if(_loc2_ || _loc2_)
                  {
                     this._dataIsDirty = true;
                     if(_loc2_ || Boolean(param1))
                     {
                     }
                  }
               }
            }
            §§goto(addr64);
         }
         invalidateProperties();
         addr64:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.commitProperties();
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(this._dataIsDirty);
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr63);
               }
               §§pop();
               if(_loc2_ || _loc2_)
               {
                  §§push(this._data);
                  if(!(_loc3_ && _loc3_))
                  {
                     addr63:
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           this._dataIsDirty = false;
                           if(!(_loc3_ && _loc1_))
                           {
                              addr78:
                              if(this._data.upgradeCurrentLevel != this._data.upgradeNextLevel)
                              {
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§push(this.rcCostLabel);
                                    if(!_loc3_)
                                    {
                                       §§push("styleName");
                                       if(_loc2_ || _loc2_)
                                       {
                                          addr390:
                                          §§push("residentialProgressComment");
                                          if(!_loc3_)
                                          {
                                             §§pop().setStyle(§§pop(),§§pop());
                                             if(!_loc3_)
                                             {
                                                §§push(this.rcCostLabel);
                                                if(_loc3_)
                                                {
                                                }
                                                addr134:
                                                §§push(false);
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   §§pop().visible = §§pop();
                                                   if(_loc2_ || _loc3_)
                                                   {
                                                      addr338:
                                                      addr150:
                                                      §§push(this.upgradeButton);
                                                      if(_loc2_)
                                                      {
                                                         §§pop().label = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.upgradeReady");
                                                         if(_loc3_)
                                                         {
                                                         }
                                                         addr409:
                                                         §§push(this.rcCostLabel);
                                                         if(_loc2_ || _loc3_)
                                                         {
                                                            §§push("styleName");
                                                         }
                                                         §§pop().text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.upgradeMax");
                                                         if(_loc2_ || _loc3_)
                                                         {
                                                            addr423:
                                                            §§push(this.rcCostLabel);
                                                            §§push(true);
                                                         }
                                                      }
                                                      §§push(false);
                                                      if(_loc2_ || Boolean(this))
                                                      {
                                                         addr346:
                                                         §§pop().includeInLayout = §§pop();
                                                         addr405:
                                                         if(_loc2_)
                                                         {
                                                            addr349:
                                                            §§push(this.upgradeButton);
                                                         }
                                                         §§push(this.rcCostLabel);
                                                         if(_loc2_)
                                                         {
                                                            §§goto(addr409);
                                                         }
                                                         §§goto(addr423);
                                                      }
                                                      §§pop().visible = §§pop();
                                                      if(_loc3_)
                                                      {
                                                      }
                                                      §§goto(addr405);
                                                   }
                                                   §§push(this.upgradeButton);
                                                   if(!(_loc3_ && Boolean(this)))
                                                   {
                                                      §§push(§§pop().sparkle);
                                                      if(_loc2_)
                                                      {
                                                         addr195:
                                                         §§push(true);
                                                         if(_loc2_ || Boolean(this))
                                                         {
                                                            §§pop().visible = §§pop();
                                                            if(_loc3_)
                                                            {
                                                            }
                                                            addr210:
                                                            §§push(this.instaBuyButton);
                                                            if(_loc2_)
                                                            {
                                                               addr359:
                                                               §§push(this.instaBuyButton);
                                                               if(_loc2_ || Boolean(this))
                                                               {
                                                                  §§push(true);
                                                                  if(_loc2_ || _loc3_)
                                                                  {
                                                                     §§push(§§pop());
                                                                     if(_loc2_)
                                                                     {
                                                                        var _loc1_:* = §§pop();
                                                                        addr362:
                                                                        if(!_loc3_)
                                                                        {
                                                                           §§pop().includeInLayout = §§pop();
                                                                           if(_loc2_)
                                                                           {
                                                                              §§push(_loc1_);
                                                                              if(_loc2_ || _loc3_)
                                                                              {
                                                                                 if(!(_loc3_ && _loc3_))
                                                                                 {
                                                                                    §§pop().visible = §§pop();
                                                                                    if(_loc2_ || _loc1_)
                                                                                    {
                                                                                       §§push(this.instaBuyButton);
                                                                                       if(_loc2_ || _loc2_)
                                                                                       {
                                                                                          §§push(this._data);
                                                                                          if(_loc2_ || Boolean(this))
                                                                                          {
                                                                                             §§push(§§pop().affordableByRc);
                                                                                             if(!(_loc3_ && _loc3_))
                                                                                             {
                                                                                                §§push(!§§pop());
                                                                                                if(_loc2_)
                                                                                                {
                                                                                                   §§pop().showPlus = §§pop();
                                                                                                   if(_loc2_)
                                                                                                   {
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          addr307:
                                                                                          §§pop().priceToConfirm = §§pop().instaFinishRCCost;
                                                                                          if(_loc2_)
                                                                                          {
                                                                                             §§push(this.upgradeButton);
                                                                                             if(_loc2_ || _loc1_)
                                                                                             {
                                                                                             }
                                                                                             §§goto(addr338);
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 addr365:
                                                                                 §§pop().visible = §§pop();
                                                                                 if(_loc2_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              addr364:
                                                                              §§goto(addr365);
                                                                           }
                                                                           addr363:
                                                                           §§goto(addr364);
                                                                           §§push(_loc1_);
                                                                        }
                                                                        §§pop().includeInLayout = §§pop();
                                                                        §§goto(addr363);
                                                                     }
                                                                     addr361:
                                                                     _loc1_ = §§pop();
                                                                     §§goto(addr362);
                                                                  }
                                                                  addr360:
                                                                  §§goto(addr361);
                                                                  §§push(§§pop());
                                                               }
                                                               §§goto(addr360);
                                                               §§push(false);
                                                            }
                                                            §§goto(addr307);
                                                            §§push(this._data);
                                                         }
                                                         §§pop().includeInLayout = §§pop();
                                                         if(_loc2_ || _loc3_)
                                                         {
                                                            §§goto(addr210);
                                                         }
                                                      }
                                                      addr194:
                                                      §§goto(addr195);
                                                      §§push(true);
                                                   }
                                                   §§push(this.upgradeButton.includeInLayout = true);
                                                   if(!_loc3_)
                                                   {
                                                      §§pop().visible = §§pop();
                                                      if(_loc3_)
                                                      {
                                                         §§goto(addr349);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr346);
                                                   }
                                                   §§goto(addr346);
                                                }
                                                §§pop().visible = §§pop();
                                             }
                                             §§push(this.instaBuyButton);
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                §§goto(addr210);
                                             }
                                             addr357:
                                             §§goto(addr359);
                                             §§push(this.instaBuyButton);
                                          }
                                          §§pop().setStyle(§§pop(),§§pop());
                                          if(_loc2_ || Boolean(this))
                                          {
                                             §§goto(addr346);
                                          }
                                          §§goto(addr423);
                                       }
                                       §§goto(addr390);
                                       §§push("residentialProgressCommentGold");
                                    }
                                    §§push(LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.upgradeBuy",[this._data.instaFinishRCCost]));
                                    if(!_loc3_)
                                    {
                                       §§pop().text = §§pop();
                                       if(_loc3_ && _loc1_)
                                       {
                                       }
                                       §§goto(addr423);
                                    }
                                    §§goto(addr409);
                                 }
                                 §§push(this.upgradeButton);
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§goto(addr194);
                                    §§push(§§pop().sparkle);
                                 }
                              }
                              else
                              {
                                 §§push(this.upgradeButton);
                                 if(!_loc3_)
                                 {
                                    §§goto(addr338);
                                 }
                              }
                              §§goto(addr338);
                              §§push(false);
                           }
                           §§push(this.rcCostLabel);
                           if(!_loc3_)
                           {
                              §§goto(addr134);
                           }
                           §§goto(addr409);
                        }
                     }
                     return;
                     §§push(§§pop());
                  }
                  §§goto(addr78);
               }
               §§goto(addr150);
            }
            §§goto(addr357);
            §§push(this.instaBuyButton);
         }
         this.upgradeIcon.dynaBmpSourceName = "upgrade_icon_all";
         if(_loc2_ || _loc1_)
         {
            §§goto(addr409);
         }
         §§goto(addr63);
      }
      
      private function handleInstaBuyClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(this._data.affordableByRc)
            {
               if(_loc2_)
               {
               }
               addr42:
            }
            else
            {
               dispatchEvent(new Event(OPEN_RC_REBUY,true));
            }
            §§goto(addr49);
         }
         dispatchEvent(new Event(INSTA_UPGRADE_BUILDING,true));
         if(!_loc2_)
         {
            §§goto(addr42);
         }
         addr49:
      }
      
      private function handleUpgradeClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            dispatchEvent(new Event(UPGRADE_BUILDING,true));
         }
      }
      
      private function _InfraUpgradeProgressComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
            }
            addr84:
            _loc1_.document = this;
            §§goto(addr87);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.width = 210;
            if(_loc2_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._InfraUpgradeProgressComponent_BriskImageDynaLib1_i(),this._InfraUpgradeProgressComponent_Group2_c(),this._InfraUpgradeProgressComponent_DynamicPlusButton1_i()];
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr87);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr87:
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _InfraUpgradeProgressComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "upgrade_icon";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.width = 31;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.height = 36;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr77);
                  }
                  _loc1_.id = "upgradeIcon";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr77);
                  }
               }
            }
            §§goto(addr104);
         }
         this.upgradeIcon = _loc1_;
         if(_loc3_ || _loc3_)
         {
            addr104:
            BindingManager.executeBindings(this,"upgradeIcon",this.upgradeIcon);
            §§goto(addr77);
         }
         addr77:
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _InfraUpgradeProgressComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr85);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.minWidth = 1;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._InfraUpgradeProgressComponent_HGroup2_c(),this._InfraUpgradeProgressComponent_MultistateButton1_i()];
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr85);
            }
         }
         _loc1_.document = this;
         addr85:
         return _loc1_;
      }
      
      private function _InfraUpgradeProgressComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr81);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
               }
               §§goto(addr81);
            }
            _loc1_.mxmlContent = [this._InfraUpgradeProgressComponent_LocaLabel1_i()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr81);
         }
         addr81:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _InfraUpgradeProgressComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.visible = false;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.minWidth = 1;
               if(_loc3_)
               {
                  _loc1_.maxDisplayedLines = 3;
                  if(!_loc2_)
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.minHeight = 1;
                        if(_loc2_)
                        {
                        }
                     }
                     _loc1_.styleName = "residentialProgressComment";
                     if(!_loc2_)
                     {
                        _loc1_.id = "rcCostLabel";
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                     §§goto(addr115);
                  }
               }
               §§goto(addr109);
            }
            §§goto(addr82);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr82:
               _loc1_.document = this;
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr99:
                  this.rcCostLabel = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                     addr109:
                     BindingManager.executeBindings(this,"rcCostLabel",this.rcCostLabel);
                     §§goto(addr115);
                  }
               }
               addr115:
               return _loc1_;
            }
         }
         §§goto(addr99);
      }
      
      private function _InfraUpgradeProgressComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.includeInLayout = false;
               if(_loc2_)
               {
                  _loc1_.addEventListener("click",this.__upgradeButton_click);
                  if(_loc2_)
                  {
                     _loc1_.id = "upgradeButton";
                     if(_loc3_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr96);
               }
            }
            §§goto(addr80);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr80:
            this.upgradeButton = _loc1_;
            if(_loc2_ || _loc3_)
            {
               addr90:
               BindingManager.executeBindings(this,"upgradeButton",this.upgradeButton);
            }
            addr96:
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      public function __upgradeButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleUpgradeClick(param1);
         }
      }
      
      private function _InfraUpgradeProgressComponent_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.width = 40;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.useConfirmation = true;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.includeInLayout = false;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr145);
               }
               addr106:
               _loc1_.addEventListener("click",this.__instaBuyButton_click);
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr118:
                  _loc1_.id = "instaBuyButton";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           addr140:
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     §§goto(addr145);
                  }
                  §§goto(addr155);
               }
               §§goto(addr145);
            }
            _loc1_.visible = false;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.iconImageName = "dd_button_icon";
               if(_loc3_)
               {
               }
               _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
               addr69:
               if(_loc2_)
               {
                  _loc1_.addEventListener("rollOver",this.__instaBuyButton_rollOver);
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr145:
                  this.instaBuyButton = _loc1_;
                  if(_loc2_ || _loc3_)
                  {
                     addr155:
                     BindingManager.executeBindings(this,"instaBuyButton",this.instaBuyButton);
                  }
                  return _loc1_;
               }
               §§goto(addr140);
            }
            _loc1_.iconLibName = "gui_resources_icons";
            if(!_loc3_)
            {
               §§goto(addr69);
            }
            §§goto(addr118);
         }
         _loc1_.addEventListener("rollOut",this.__instaBuyButton_rollOut);
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr106);
         }
         §§goto(addr155);
      }
      
      public function __instaBuyButton_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.upgradeButton.visible = false;
            if(_loc3_)
            {
            }
            §§goto(addr30);
         }
         this.rcCostLabel.visible = true;
         addr30:
      }
      
      public function __instaBuyButton_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.upgradeButton.visible = true;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr31);
         }
         this.rcCostLabel.visible = false;
         addr31:
      }
      
      public function __instaBuyButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.handleInstaBuyClick(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get instaBuyButton() : DynamicPlusButton
      {
         return this._936519491instaBuyButton;
      }
      
      public function set instaBuyButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._936519491instaBuyButton;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._936519491instaBuyButton = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"instaBuyButton",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get rcCostLabel() : LocaLabel
      {
         return this._746926070rcCostLabel;
      }
      
      public function set rcCostLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._746926070rcCostLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._746926070rcCostLabel = param1;
                  if(_loc4_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rcCostLabel",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get upgradeButton() : MultistateButton
      {
         return this._676505710upgradeButton;
      }
      
      public function set upgradeButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._676505710upgradeButton;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._676505710upgradeButton = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"upgradeButton",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get upgradeIcon() : BriskImageDynaLib
      {
         return this._1844912971upgradeIcon;
      }
      
      public function set upgradeIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1844912971upgradeIcon;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1844912971upgradeIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"upgradeIcon",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
   }
}

