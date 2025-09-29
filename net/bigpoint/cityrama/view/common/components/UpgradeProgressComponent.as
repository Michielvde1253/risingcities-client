package net.bigpoint.cityrama.view.common.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.residentialBook.vo.UpgradeProgressVo;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ProgressBarComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class UpgradeProgressComponent extends Group
   {
      public static const UPGRADE_BUILDING:String = "upgradeBuilding";
      
      public static const BUY_DD:String = "buyDD";
      
      public static const BUY_UPGRADE:String = "buyUpgrade";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         UPGRADE_BUILDING = "upgradeBuilding";
         if(!_loc1_)
         {
            BUY_DD = "buyDD";
            if(_loc2_)
            {
               BUY_UPGRADE = "buyUpgrade";
            }
         }
      }
      
      private var _1271589544buyButton:DynamicPlusButton;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _1131509414progressBar:ProgressBarComponent;
      
      private var _676505710upgradeButton:MultistateButton;
      
      private var _1844912971upgradeIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:UpgradeProgressVo;
      
      private var _dataIsDirty:Boolean;
      
      public function UpgradeProgressComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc2_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.mxmlContent = [this._UpgradeProgressComponent_HGroup1_c()];
                  if(_loc2_ || _loc2_)
                  {
                     this.addEventListener("creationComplete",this.___UpgradeProgressComponent_Group1_creationComplete);
                     if(_loc2_ || _loc1_)
                     {
                     }
                  }
               }
            }
            §§goto(addr82);
         }
         this.addEventListener("removedFromStage",this.___UpgradeProgressComponent_Group1_removedFromStage);
         addr82:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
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
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               this._dataIsDirty = true;
               if(_loc2_)
               {
                  invalidateProperties();
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.commitProperties();
            if(!(_loc3_ && _loc2_))
            {
               if(this._dataIsDirty)
               {
                  if(!(_loc3_ && _loc1_))
                  {
                     this._dataIsDirty = false;
                     if(_loc2_ || _loc1_)
                     {
                        §§push(this._data);
                        if(!(_loc3_ && _loc3_))
                        {
                           addr188:
                           §§push(§§pop().upgradeCurrentLevel);
                           if(!_loc3_)
                           {
                              §§push(this._data);
                              if(!_loc3_)
                              {
                                 addr191:
                                 §§push(§§pop().upgradeNextLevel);
                                 if(!_loc3_)
                                 {
                                    if(§§pop() != §§pop())
                                    {
                                       if(!_loc3_)
                                       {
                                          §§push(this.upgradeButton);
                                          if(!_loc3_)
                                          {
                                             §§pop().label = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.upgradeReady");
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                addr571:
                                                §§push(this.upgradeButton);
                                                if(_loc2_ || _loc1_)
                                                {
                                                   §§push(§§pop().sparkle);
                                                   if(!(_loc3_ && _loc1_))
                                                   {
                                                      §§push(true);
                                                      if(_loc2_ || _loc1_)
                                                      {
                                                         §§pop().visible = §§pop();
                                                         if(!_loc3_)
                                                         {
                                                            addr678:
                                                            §§push(this.upgradeButton);
                                                            if(_loc2_ || _loc3_)
                                                            {
                                                               §§push(§§pop().sparkle);
                                                            }
                                                            §§pop().visible = false;
                                                            if(_loc2_ || _loc3_)
                                                            {
                                                            }
                                                         }
                                                         addr499:
                                                         §§push(this.buyButton);
                                                         if(!(_loc3_ && _loc1_))
                                                         {
                                                            §§push(this._data);
                                                            if(_loc2_ || Boolean(this))
                                                            {
                                                               addr646:
                                                               §§push(§§pop().hasEnoughMoney);
                                                               if(_loc2_ || Boolean(this))
                                                               {
                                                                  addr525:
                                                                  §§push(!§§pop());
                                                                  if(_loc2_ || _loc3_)
                                                                  {
                                                                     §§pop().showPlus = §§pop();
                                                                     if(_loc2_ || _loc3_)
                                                                     {
                                                                     }
                                                                     addr755:
                                                                     this.infoLabel.text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.upgradeMax");
                                                                     addr749:
                                                                  }
                                                                  addr657:
                                                                  §§pop().visible = §§pop();
                                                                  if(_loc2_ || _loc3_)
                                                                  {
                                                                  }
                                                                  addr697:
                                                                  §§push(this.progressBar);
                                                                  if(_loc2_)
                                                                  {
                                                                     addr701:
                                                                     §§push(false);
                                                                     if(_loc2_ || _loc2_)
                                                                     {
                                                                        addr709:
                                                                        §§pop().includeInLayout = §§pop();
                                                                        if(_loc3_ && _loc3_)
                                                                        {
                                                                        }
                                                                        addr735:
                                                                        §§push(this.infoLabel);
                                                                        if(_loc2_ || _loc1_)
                                                                        {
                                                                           addr746:
                                                                           §§pop().setStyle("styleName","residentialProgressCommentGold");
                                                                           addr744:
                                                                           if(!_loc3_)
                                                                           {
                                                                              §§goto(addr749);
                                                                           }
                                                                        }
                                                                        §§goto(addr749);
                                                                     }
                                                                     addr720:
                                                                     §§pop().visible = §§pop();
                                                                     if(_loc2_ || _loc3_)
                                                                     {
                                                                        §§goto(addr735);
                                                                     }
                                                                     §§goto(addr749);
                                                                  }
                                                                  §§goto(addr720);
                                                                  §§push(false);
                                                               }
                                                               §§pop().includeInLayout = §§pop();
                                                               if(!(_loc3_ && _loc2_))
                                                               {
                                                                  §§push(this.buyButton);
                                                               }
                                                               §§goto(addr735);
                                                            }
                                                            addr547:
                                                            §§pop().priceToConfirm = §§pop().price;
                                                            if(_loc2_)
                                                            {
                                                               addr551:
                                                               §§push(this.buyButton);
                                                               if(_loc3_)
                                                               {
                                                               }
                                                               §§goto(addr697);
                                                            }
                                                            addr606:
                                                            §§push(this.infoLabel);
                                                            if(_loc2_)
                                                            {
                                                               addr610:
                                                               §§push(LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.untillUpgrade",[this._data.upgradeNextLevel]));
                                                               if(_loc2_ || Boolean(this))
                                                               {
                                                                  §§pop().text = §§pop();
                                                                  if(_loc3_ && _loc1_)
                                                                  {
                                                                  }
                                                               }
                                                               §§goto(addr755);
                                                            }
                                                            §§goto(addr744);
                                                         }
                                                         §§pop().addEventListener(MouseEvent.CLICK,this.handleBuyUpgradeClick);
                                                         if(_loc2_)
                                                         {
                                                         }
                                                         addr397:
                                                      }
                                                      addr126:
                                                      §§pop().includeInLayout = §§pop();
                                                      if(_loc2_)
                                                      {
                                                         §§push(this.progressBar);
                                                         if(_loc2_)
                                                         {
                                                            §§push(this._data);
                                                            if(_loc2_ || _loc2_)
                                                            {
                                                               §§push(§§pop().currentProgress);
                                                               if(_loc2_)
                                                               {
                                                                  §§pop().progress = §§pop() / this._data.neededProgress;
                                                                  if(!(_loc3_ && _loc2_))
                                                                  {
                                                                     addr252:
                                                                     §§push(this.progressBar);
                                                                     if(!(_loc3_ && _loc3_))
                                                                     {
                                                                        §§push(this._data);
                                                                     }
                                                                     §§push(this.progressBar);
                                                                     if(_loc2_)
                                                                     {
                                                                        §§push(false);
                                                                        if(_loc2_)
                                                                        {
                                                                           addr432:
                                                                           §§push(§§pop());
                                                                           if(!_loc3_)
                                                                           {
                                                                              var _loc1_:* = §§pop();
                                                                              if(_loc2_)
                                                                              {
                                                                                 §§pop().includeInLayout = §§pop();
                                                                                 if(!(_loc3_ && Boolean(this)))
                                                                                 {
                                                                                    §§push(_loc1_);
                                                                                    if(!_loc3_)
                                                                                    {
                                                                                       if(!_loc3_)
                                                                                       {
                                                                                          §§pop().visible = §§pop();
                                                                                          if(_loc3_ && Boolean(this))
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          addr442:
                                                                                          §§pop().visible = §§pop();
                                                                                          if(_loc2_)
                                                                                          {
                                                                                             §§push(this.buyButton);
                                                                                             if(!(_loc3_ && _loc1_))
                                                                                             {
                                                                                                addr459:
                                                                                                this.buyButton.includeInLayout = _loc1_ = true;
                                                                                                addr461:
                                                                                                §§push(_loc1_);
                                                                                                if(_loc2_)
                                                                                                {
                                                                                                   §§pop().visible = §§pop();
                                                                                                   if(!(_loc3_ && _loc1_))
                                                                                                   {
                                                                                                      addr472:
                                                                                                      §§push(this.upgradeButton);
                                                                                                      if(!(_loc3_ && _loc2_))
                                                                                                      {
                                                                                                         addr486:
                                                                                                         this.upgradeButton.includeInLayout = _loc1_ = false;
                                                                                                         addr488:
                                                                                                         §§push(_loc1_);
                                                                                                         if(!_loc3_)
                                                                                                         {
                                                                                                            §§pop().visible = §§pop();
                                                                                                            if(_loc2_ || _loc1_)
                                                                                                            {
                                                                                                               §§goto(addr499);
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr678);
                                                                                                         addr485:
                                                                                                         addr483:
                                                                                                         addr484:
                                                                                                      }
                                                                                                      §§push(false);
                                                                                                      if(!_loc3_)
                                                                                                      {
                                                                                                         §§pop().includeInLayout = §§pop();
                                                                                                         if(!_loc3_)
                                                                                                         {
                                                                                                            §§goto(addr678);
                                                                                                            §§push(this.upgradeButton);
                                                                                                         }
                                                                                                         §§goto(addr735);
                                                                                                      }
                                                                                                      §§goto(addr678);
                                                                                                   }
                                                                                                   §§goto(addr697);
                                                                                                }
                                                                                                §§goto(addr657);
                                                                                                addr458:
                                                                                                addr456:
                                                                                                addr457:
                                                                                             }
                                                                                             §§goto(addr499);
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr606);
                                                                                    }
                                                                                    §§goto(addr709);
                                                                                 }
                                                                                 addr434:
                                                                                 if(!(_loc3_ && _loc1_))
                                                                                 {
                                                                                    §§goto(addr442);
                                                                                 }
                                                                                 §§goto(addr709);
                                                                              }
                                                                              addr433:
                                                                              §§goto(addr434);
                                                                              §§push(_loc1_);
                                                                           }
                                                                           §§pop().includeInLayout = §§pop();
                                                                           §§goto(addr433);
                                                                        }
                                                                        addr431:
                                                                        _loc1_ = §§pop();
                                                                        §§goto(addr432);
                                                                     }
                                                                     else
                                                                     {
                                                                        addr429:
                                                                        §§push(true);
                                                                     }
                                                                     §§goto(addr431);
                                                                     §§push(§§pop());
                                                                  }
                                                                  §§push(this.buyButton);
                                                                  if(_loc2_)
                                                                  {
                                                                     §§push(this.buyButton);
                                                                     if(!(_loc3_ && _loc1_))
                                                                     {
                                                                        §§push(true);
                                                                        if(_loc2_)
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(_loc2_ || _loc1_)
                                                                           {
                                                                              _loc1_ = §§pop();
                                                                              if(!_loc3_)
                                                                              {
                                                                                 §§pop().includeInLayout = §§pop();
                                                                                 if(!_loc3_)
                                                                                 {
                                                                                    §§push(_loc1_);
                                                                                    if(_loc2_ || _loc3_)
                                                                                    {
                                                                                       if(_loc2_ || _loc3_)
                                                                                       {
                                                                                          §§pop().visible = §§pop();
                                                                                          if(!_loc3_)
                                                                                          {
                                                                                             §§push(this.upgradeButton);
                                                                                             if(_loc3_)
                                                                                             {
                                                                                             }
                                                                                             §§goto(addr678);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             §§goto(addr472);
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr525);
                                                                                 }
                                                                              }
                                                                              §§goto(addr461);
                                                                           }
                                                                           §§goto(addr459);
                                                                        }
                                                                        §§goto(addr458);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr456);
                                                                     }
                                                                  }
                                                               }
                                                               addr169:
                                                               §§push(§§pop() + "/");
                                                               if(!_loc3_)
                                                               {
                                                                  §§push(§§pop() + this._data.neededProgress);
                                                               }
                                                               §§pop().label = §§pop();
                                                               if(!(_loc3_ && _loc2_))
                                                               {
                                                                  §§push(this._data);
                                                               }
                                                               §§push(this.infoLabel);
                                                               if(_loc2_)
                                                               {
                                                                  addr582:
                                                                  §§push("styleName");
                                                                  if(!(_loc3_ && Boolean(this)))
                                                                  {
                                                                     §§push("residentialProgressComment");
                                                                     if(!(_loc3_ && Boolean(this)))
                                                                     {
                                                                        §§pop().setStyle(§§pop(),§§pop());
                                                                        if(_loc2_ || _loc1_)
                                                                        {
                                                                           §§goto(addr606);
                                                                        }
                                                                        §§goto(addr525);
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr746);
                                                            }
                                                            §§goto(addr169);
                                                            §§push(§§pop().currentProgress);
                                                         }
                                                         §§goto(addr525);
                                                      }
                                                      §§goto(addr755);
                                                   }
                                                   §§goto(addr126);
                                                   §§push(true);
                                                }
                                                §§pop().addEventListener(MouseEvent.CLICK,this.handleUpgradeClick);
                                                if(_loc2_)
                                                {
                                                   §§goto(addr169);
                                                }
                                             }
                                             addr562:
                                             §§push(this.upgradeButton);
                                             if(_loc2_ || _loc2_)
                                             {
                                                §§goto(addr571);
                                             }
                                             else
                                             {
                                                §§goto(addr678);
                                             }
                                          }
                                          §§push(this.upgradeButton);
                                          if(_loc2_ || _loc2_)
                                          {
                                             §§push(true);
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                §§push(§§pop());
                                                if(_loc2_ || _loc1_)
                                                {
                                                   _loc1_ = §§pop();
                                                   if(_loc2_ || _loc1_)
                                                   {
                                                      §§pop().includeInLayout = §§pop();
                                                      if(_loc2_)
                                                      {
                                                         §§push(_loc1_);
                                                         if(_loc2_)
                                                         {
                                                            if(_loc2_)
                                                            {
                                                               §§pop().visible = §§pop();
                                                               if(!(_loc3_ && _loc2_))
                                                               {
                                                                  §§goto(addr397);
                                                               }
                                                               §§goto(addr562);
                                                            }
                                                         }
                                                         §§goto(addr678);
                                                      }
                                                   }
                                                   §§goto(addr488);
                                                }
                                                §§goto(addr486);
                                             }
                                             §§goto(addr485);
                                          }
                                          else
                                          {
                                             §§goto(addr483);
                                          }
                                       }
                                       §§goto(addr525);
                                       §§push(this.progressBar);
                                    }
                                    else
                                    {
                                       §§push(this.buyButton);
                                       if(_loc2_ || _loc1_)
                                       {
                                          addr643:
                                          §§push(false);
                                          if(!_loc3_)
                                          {
                                             §§goto(addr646);
                                          }
                                          §§goto(addr525);
                                       }
                                    }
                                    §§goto(addr525);
                                    §§push(false);
                                 }
                                 if(§§pop() == §§pop())
                                 {
                                    if(!_loc3_)
                                    {
                                       §§push(this.infoLabel);
                                       if(!_loc3_)
                                       {
                                          §§push(this.infoLabel);
                                          if(_loc2_ || _loc1_)
                                          {
                                             §§push(false);
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                addr407:
                                                §§push(§§pop());
                                                if(_loc2_)
                                                {
                                                   _loc1_ = §§pop();
                                                   if(_loc2_)
                                                   {
                                                      §§pop().includeInLayout = §§pop();
                                                      if(_loc2_ || Boolean(this))
                                                      {
                                                         §§push(_loc1_);
                                                         if(!_loc3_)
                                                         {
                                                            if(_loc2_)
                                                            {
                                                               §§pop().visible = §§pop();
                                                               if(_loc3_ && _loc2_)
                                                               {
                                                               }
                                                               §§goto(addr551);
                                                            }
                                                         }
                                                         addr410:
                                                         §§pop().visible = §§pop();
                                                         if(_loc2_ || _loc3_)
                                                         {
                                                            §§push(this.progressBar);
                                                            if(!(_loc3_ && _loc2_))
                                                            {
                                                               §§goto(addr429);
                                                               §§push(this.progressBar);
                                                            }
                                                            §§goto(addr525);
                                                         }
                                                      }
                                                      addr409:
                                                      §§goto(addr410);
                                                   }
                                                   addr408:
                                                   §§goto(addr409);
                                                   §§push(_loc1_);
                                                }
                                                §§pop().includeInLayout = §§pop();
                                                §§goto(addr408);
                                             }
                                             addr406:
                                             _loc1_ = §§pop();
                                             §§goto(addr407);
                                          }
                                          else
                                          {
                                             addr404:
                                             §§push(true);
                                          }
                                          §§goto(addr406);
                                          §§push(§§pop());
                                       }
                                       §§goto(addr610);
                                    }
                                    §§goto(addr499);
                                 }
                                 else
                                 {
                                    §§push(this.infoLabel);
                                    if(!_loc3_)
                                    {
                                       §§goto(addr404);
                                       §§push(this.infoLabel);
                                    }
                                 }
                                 §§goto(addr582);
                              }
                              addr190:
                              §§goto(addr191);
                              §§push(§§pop().neededProgress);
                           }
                           §§goto(addr190);
                           §§push(this._data);
                        }
                        §§goto(addr188);
                        §§push(§§pop().currentProgress);
                     }
                     §§push(this.upgradeButton);
                     if(!_loc3_)
                     {
                        §§goto(addr472);
                     }
                     §§goto(addr678);
                  }
                  §§push(this.buyButton);
                  if(_loc2_)
                  {
                     §§goto(addr547);
                     §§push(this._data);
                  }
                  else
                  {
                     §§goto(addr643);
                  }
                  §§goto(addr525);
               }
               §§goto(addr756);
            }
            §§push(this.progressBar);
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr252);
            }
            §§goto(addr701);
         }
         this.upgradeIcon.dynaBmpSourceName = "upgrade_icon_all";
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr525);
         }
         addr756:
      }
      
      private function handleUpgradeClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            dispatchEvent(new Event(UPGRADE_BUILDING,true));
         }
      }
      
      private function handleBuyUpgradeClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this.buyButton.showPlus)
            {
               if(!_loc2_)
               {
                  dispatchEvent(new Event(BUY_DD,true));
                  if(_loc3_)
                  {
                  }
               }
               addr53:
               dispatchEvent(new Event(BUY_UPGRADE,true));
               if(!_loc2_)
               {
                  this.data = this._data;
               }
            }
            else
            {
               this._data.currentProgress = this._data.neededProgress;
               if(!_loc2_)
               {
                  §§goto(addr53);
               }
            }
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.buyButton);
            if(_loc1_)
            {
               §§pop().addEventListener(MouseEvent.MOUSE_OVER,this.handleMouseOver);
               §§goto(addr61);
            }
            §§pop().addEventListener(MouseEvent.MOUSE_OUT,this.handleMouseOut);
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr61);
         }
         invalidateProperties();
         addr61:
         if(_loc1_ || _loc2_)
         {
            §§push(this.buyButton);
         }
      }
      
      private function handleRemoved() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.buyButton);
            if(!(_loc2_ && Boolean(this)))
            {
               §§pop().removeEventListener(MouseEvent.MOUSE_OVER,this.handleMouseOver);
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr82);
            }
            §§goto(addr59);
         }
         §§push(this.buyButton);
         if(!(_loc2_ && Boolean(this)))
         {
            addr59:
            §§pop().removeEventListener(MouseEvent.MOUSE_OUT,this.handleMouseOut);
            if(_loc1_)
            {
               addr68:
               this.buyButton.removeEventListener(MouseEvent.CLICK,this.handleBuyUpgradeClick);
               if(_loc1_)
               {
                  this.upgradeButton.removeEventListener(MouseEvent.CLICK,this.handleUpgradeClick);
               }
            }
            addr82:
            return;
         }
         §§goto(addr68);
      }
      
      private function handleMouseOut(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc3_)
         {
            if(this._data.currentProgress != this._data.neededProgress)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(this.progressBar);
                  if(_loc4_ || _loc2_)
                  {
                     §§push(true);
                     if(!_loc3_)
                     {
                        §§pop().visible = §§pop();
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        addr116:
                        this.infoLabel.text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.untillUpgrade",[this._data.upgradeNextLevel]);
                        addr114:
                     }
                     addr65:
                     §§pop().includeInLayout = §§pop();
                     if(_loc4_ || Boolean(this))
                     {
                     }
                  }
                  addr64:
                  §§goto(addr65);
                  §§push(true);
               }
               §§goto(addr114);
            }
            else
            {
               this.upgradeButton.visible = this.upgradeButton.includeInLayout = true;
               if(_loc4_ || Boolean(this))
               {
                  §§push(this.infoLabel);
                  if(!_loc3_)
                  {
                     §§pop().visible = this.infoLabel.includeInLayout = false;
                     if(_loc4_)
                     {
                        §§goto(addr114);
                     }
                  }
                  §§goto(addr116);
               }
            }
            return;
         }
         §§goto(addr64);
         §§push(this.progressBar);
      }
      
      private function handleMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            if(this._data.currentProgress != this._data.neededProgress)
            {
               if(_loc4_)
               {
                  §§push(this.progressBar);
                  if(!_loc3_)
                  {
                     §§push(false);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§pop().visible = §§pop();
                        addr104:
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§push(this.progressBar);
                        }
                        this.infoLabel.text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.upgradeBuy",[LocaUtils.getThousendSeperatedNumber(this._data.price)]);
                     }
                     addr55:
                     §§pop().includeInLayout = §§pop();
                     if(!_loc4_)
                     {
                        addr77:
                        §§push(this.infoLabel);
                        if(!_loc3_)
                        {
                           var _loc2_:Boolean;
                           this.infoLabel.includeInLayout = _loc2_ = true;
                           §§pop().visible = _loc2_;
                           if(!(_loc3_ && _loc2_))
                           {
                              §§goto(addr104);
                           }
                        }
                     }
                     §§goto(addr104);
                  }
                  §§goto(addr55);
                  §§push(false);
               }
            }
            else
            {
               this.upgradeButton.visible = this.upgradeButton.includeInLayout = false;
               if(_loc4_ || Boolean(param1))
               {
                  §§goto(addr77);
               }
            }
            return;
         }
         §§goto(addr104);
      }
      
      private function _UpgradeProgressComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.width = 218;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.mxmlContent = [this._UpgradeProgressComponent_Group2_c(),this._UpgradeProgressComponent_VGroup1_c(),this._UpgradeProgressComponent_DynamicPlusButton1_i()];
                     if(_loc3_ && _loc2_)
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
               §§goto(addr87);
            }
         }
         _loc1_.document = this;
         addr87:
         return _loc1_;
      }
      
      private function _UpgradeProgressComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.width = 31;
            if(_loc2_ || _loc3_)
            {
               _loc1_.height = 36;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._UpgradeProgressComponent_BriskImageDynaLib1_i()];
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr70);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr70);
            }
         }
         addr70:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _UpgradeProgressComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc2_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.dynaBmpSourceName = "upgrade_icon";
         if(!_loc3_)
         {
            _loc1_.id = "upgradeIcon";
            if(_loc2_ || Boolean(this))
            {
            }
            addr68:
            this.upgradeIcon = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr73);
            }
            addr73:
            BindingManager.executeBindings(this,"upgradeIcon",this.upgradeIcon);
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _UpgradeProgressComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.gap = 4;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.mxmlContent = [this._UpgradeProgressComponent_ProgressBarComponent1_i(),this._UpgradeProgressComponent_LocaLabel1_i(),this._UpgradeProgressComponent_MultistateButton1_i()];
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr93);
               }
            }
            §§goto(addr90);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr90:
               _loc1_.document = this;
               §§goto(addr93);
            }
         }
         addr93:
         return _loc1_;
      }
      
      private function _UpgradeProgressComponent_ProgressBarComponent1_i() : ProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ProgressBarComponent = new ProgressBarComponent();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.progress = 0.5;
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "progressBar";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr69:
                  this.progressBar = _loc1_;
                  if(_loc3_)
                  {
                     BindingManager.executeBindings(this,"progressBar",this.progressBar);
                  }
               }
            }
            §§goto(addr80);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr69);
         }
         addr80:
         return _loc1_;
      }
      
      private function _UpgradeProgressComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.styleName = "residentialProgressComment";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.id = "infoLabel";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                           §§goto(addr89);
                        }
                     }
                  }
                  this.infoLabel = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr89);
               }
            }
         }
         BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
         addr89:
         return _loc1_;
      }
      
      private function _UpgradeProgressComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.includeInLayout = false;
               if(!_loc3_)
               {
                  _loc1_.id = "upgradeButton";
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               addr78:
               this.upgradeButton = _loc1_;
               if(_loc2_)
               {
                  addr83:
                  BindingManager.executeBindings(this,"upgradeButton",this.upgradeButton);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr78);
         }
         §§goto(addr83);
      }
      
      private function _UpgradeProgressComponent_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(_loc2_)
         {
            _loc1_.width = 40;
            if(_loc2_)
            {
               _loc1_.useConfirmation = true;
               if(_loc2_)
               {
                  _loc1_.iconImageName = "dd_button_icon";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.iconLibName = "gui_resources_icons";
                     if(_loc2_)
                     {
                     }
                     addr57:
                     _loc1_.id = "buyButton";
                     if(_loc2_)
                     {
                     }
                     addr94:
                     BindingManager.executeBindings(this,"buyButton",this.buyButton);
                     §§goto(addr100);
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc2_)
                     {
                     }
                     addr100:
                     return _loc1_;
                  }
               }
               this.buyButton = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr94);
            }
         }
         _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
         if(_loc2_)
         {
         }
         §§goto(addr57);
      }
      
      public function ___UpgradeProgressComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      public function ___UpgradeProgressComponent_Group1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleRemoved();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buyButton() : DynamicPlusButton
      {
         return this._1271589544buyButton;
      }
      
      public function set buyButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1271589544buyButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buyButton",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1271589544buyButton = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1213523686infoLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1213523686infoLabel = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : ProgressBarComponent
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:ProgressBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1131509414progressBar;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr37:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     addr43:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1131509414progressBar = param1;
         if(_loc4_)
         {
            §§goto(addr37);
         }
         §§goto(addr43);
      }
      
      [Bindable(event="propertyChange")]
      public function get upgradeButton() : MultistateButton
      {
         return this._676505710upgradeButton;
      }
      
      public function set upgradeButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._676505710upgradeButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._676505710upgradeButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"upgradeButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get upgradeIcon() : BriskImageDynaLib
      {
         return this._1844912971upgradeIcon;
      }
      
      public function set upgradeIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1844912971upgradeIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1844912971upgradeIcon = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"upgradeIcon",_loc2_,param1));
         addr73:
      }
   }
}

