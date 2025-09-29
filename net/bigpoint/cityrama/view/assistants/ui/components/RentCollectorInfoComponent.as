package net.bigpoint.cityrama.view.assistants.ui.components
{
   import net.bigpoint.cityrama.model.assistants.vo.RentCollectorSideMenuVo;
   import net.bigpoint.cityrama.view.assistants.ui.skins.RentCollectorHireInfoSkin;
   import net.bigpoint.cityrama.view.assistants.ui.skins.RentCollectorIdleInfoSkin;
   import net.bigpoint.cityrama.view.assistants.ui.skins.RentCollectorRunningInfoSkin;
   import net.bigpoint.cityrama.view.assistants.ui.skins.RentCollectorSuccessSkin;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class RentCollectorInfoComponent extends SkinnableComponent
   {
      public static const IDLE_INFO:String = "IDLE_INFO";
      
      public static const HIRE_INFO:String = "HIRE_INFO";
      
      public static const SUCCESS:String = "SUCCESS";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || RentCollectorInfoComponent)
      {
         IDLE_INFO = "IDLE_INFO";
         if(!(_loc2_ && RentCollectorInfoComponent))
         {
            HIRE_INFO = "HIRE_INFO";
            if(_loc2_)
            {
            }
            addr64:
            _skinParts = {
               "infoText":false,
               "saleIcon":false,
               "costLabel":false,
               "ppAmount":false,
               "progressTimer":false,
               "vcAmount":false,
               "header":true,
               "epAmount":false,
               "attentionIcon":false
            };
            §§goto(addr85);
         }
      }
      
      public static const RUNNING_INFO:String = "RUNNING_INFO";
      
      if(_loc1_)
      {
         SUCCESS = "SUCCESS";
         if(_loc2_ && _loc2_)
         {
         }
         addr85:
         return;
      }
      §§goto(addr64);
      
      public var header:LocaLabel;
      
      public var infoText:LocaLabel;
      
      public var progressTimer:TimerBarComponent;
      
      public var costLabel:LocaLabel;
      
      public var vcAmount:LocaLabel;
      
      public var ppAmount:LocaLabel;
      
      public var epAmount:LocaLabel;
      
      public var attentionIcon:BriskImageDynaLib;
      
      public var saleIcon:BriskImageDynaLib;
      
      private var _data:RentCollectorSideMenuVo;
      
      private var _isDirty:Boolean;
      
      public function RentCollectorInfoComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(Boolean(this._data));
               if(!(_loc2_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr47);
               }
               §§pop();
               if(_loc3_)
               {
                  §§push(this._isDirty);
                  if(!_loc2_)
                  {
                     §§push(§§pop());
                  }
                  addr47:
                  if(§§pop())
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr67:
                     §§push(this._data);
                     loop0:
                     while(true)
                     {
                        var _loc1_:* = §§pop().currentState;
                        if(!_loc2_)
                        {
                           §§push(IDLE_INFO);
                           if(!(_loc2_ && _loc2_))
                           {
                              §§push(_loc1_);
                              if(_loc3_ || Boolean(this))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc2_)
                                    {
                                       §§push(0);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    else
                                    {
                                       addr664:
                                       §§push(1);
                                       if(_loc2_ && _loc2_)
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(HIRE_INFO);
                                    if(_loc3_)
                                    {
                                    }
                                    addr699:
                                    if(§§pop() === _loc1_)
                                    {
                                       addr701:
                                       §§push(3);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    else
                                    {
                                       §§push(4);
                                    }
                                 }
                                 addr709:
                                 switch(§§pop())
                                 {
                                    case 0:
                                       §§push(this.infoText);
                                       if(_loc3_)
                                       {
                                          if(§§pop())
                                          {
                                             if(!(_loc2_ && _loc3_))
                                             {
                                                §§push(this.infoText);
                                                if(!_loc2_)
                                                {
                                                   §§push(LocaUtils.getString(String("rcl.misc.rentCollector"),String("rcl.misc.rentCollector.flavour.idle")));
                                                   if(_loc3_)
                                                   {
                                                      §§pop().text = §§pop();
                                                      if(_loc2_ && Boolean(this))
                                                      {
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr134:
                                                      §§pop().text = §§pop();
                                                      if(_loc2_ && Boolean(_loc1_))
                                                      {
                                                         addr371:
                                                         this.vcAmount.text = LocaUtils.getThousendSeperatedNumber(this._data.collectedVC);
                                                         addr369:
                                                         if(_loc3_)
                                                         {
                                                            addr379:
                                                            §§push(this.ppAmount);
                                                            if(_loc3_)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(_loc3_ || Boolean(_loc1_))
                                                                  {
                                                                     addr391:
                                                                     §§push(this.ppAmount);
                                                                     if(_loc2_ && _loc2_)
                                                                     {
                                                                     }
                                                                     addr477:
                                                                     this.ppAmount.includeInLayout = _loc1_ = true;
                                                                     addr480:
                                                                     §§pop().visible = _loc1_;
                                                                     addr479:
                                                                     addr478:
                                                                     if(!_loc2_)
                                                                     {
                                                                        addr485:
                                                                        this.ppAmount.text = LocaUtils.getThousendSeperatedNumber(this._data.collectedPP);
                                                                        addr483:
                                                                        if(_loc3_ || _loc2_)
                                                                        {
                                                                        }
                                                                     }
                                                                     addr618:
                                                                     break loop0;
                                                                     addr476:
                                                                     addr475:
                                                                     addr474:
                                                                     addr472:
                                                                  }
                                                               }
                                                               addr498:
                                                               §§push(this.epAmount);
                                                               if(_loc3_ || _loc2_)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc2_)
                                                                     {
                                                                     }
                                                                     break loop0;
                                                                  }
                                                                  §§goto(addr618);
                                                               }
                                                               addr597:
                                                               this.epAmount.includeInLayout = _loc1_ = true;
                                                               addr600:
                                                               §§pop().visible = _loc1_;
                                                               if(_loc3_ || _loc2_)
                                                               {
                                                                  addr610:
                                                                  this.epAmount.text = LocaUtils.getThousendSeperatedNumber(this._data.collectedEP);
                                                                  addr608:
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§goto(addr618);
                                                                  }
                                                               }
                                                               break loop0;
                                                               addr596:
                                                               addr595:
                                                               addr594:
                                                               addr592:
                                                            }
                                                            §§push(this.ppAmount);
                                                            if(!(_loc2_ && _loc1_))
                                                            {
                                                               §§push(false);
                                                               if(_loc3_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc3_ || _loc1_)
                                                                  {
                                                                     _loc1_ = §§pop();
                                                                     if(!(_loc2_ && Boolean(this)))
                                                                     {
                                                                        §§pop().includeInLayout = §§pop();
                                                                        if(!_loc2_)
                                                                        {
                                                                           §§push(_loc1_);
                                                                           if(!_loc2_)
                                                                           {
                                                                              if(_loc3_)
                                                                              {
                                                                                 §§pop().visible = §§pop();
                                                                                 if(_loc3_ || _loc3_)
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 §§goto(addr608);
                                                                              }
                                                                              §§goto(addr480);
                                                                           }
                                                                           §§goto(addr479);
                                                                        }
                                                                        §§goto(addr478);
                                                                     }
                                                                     §§goto(addr477);
                                                                  }
                                                                  §§goto(addr476);
                                                               }
                                                               §§goto(addr475);
                                                            }
                                                            §§goto(addr474);
                                                         }
                                                      }
                                                      §§push(this.epAmount);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§push(this.epAmount);
                                                         if(_loc3_)
                                                         {
                                                            §§push(false);
                                                            if(_loc3_ || Boolean(this))
                                                            {
                                                               §§push(§§pop());
                                                               if(!(_loc2_ && _loc2_))
                                                               {
                                                                  _loc1_ = §§pop();
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§pop().includeInLayout = §§pop();
                                                                     if(_loc3_)
                                                                     {
                                                                        §§push(_loc1_);
                                                                        if(!(_loc2_ && Boolean(this)))
                                                                        {
                                                                           if(_loc3_)
                                                                           {
                                                                              §§pop().visible = §§pop();
                                                                              if(!(_loc2_ && Boolean(this)))
                                                                              {
                                                                                 §§push(this._data);
                                                                                 if(!(_loc3_ || _loc3_))
                                                                                 {
                                                                                    continue;
                                                                                 }
                                                                                 §§push(§§pop().collectedEP);
                                                                              }
                                                                              §§goto(addr608);
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr600);
                                                                  }
                                                                  §§goto(addr597);
                                                               }
                                                               §§goto(addr596);
                                                            }
                                                            §§goto(addr595);
                                                         }
                                                         §§goto(addr594);
                                                      }
                                                      §§goto(addr592);
                                                   }
                                                   addr261:
                                                   break loop0;
                                                }
                                                addr109:
                                                if(§§pop())
                                                {
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      addr250:
                                                      §§push(this.infoText);
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                         addr126:
                                                         §§goto(addr134);
                                                         §§push(LocaUtils.getString(String("rcl.misc.rentCollector"),String("rcl.misc.rentCollector.flavour.offers")));
                                                      }
                                                      this.infoText.visible = _loc1_ = false;
                                                      §§pop().includeInLayout = _loc1_;
                                                      if(!_loc2_)
                                                      {
                                                         §§goto(addr261);
                                                      }
                                                      else
                                                      {
                                                         addr583:
                                                         §§push(this.epAmount);
                                                         if(_loc3_ || _loc1_)
                                                         {
                                                            §§goto(addr597);
                                                         }
                                                         §§goto(addr610);
                                                      }
                                                   }
                                                   §§goto(addr483);
                                                }
                                                §§push(this.attentionIcon);
                                                if(!(_loc2_ && _loc1_))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc2_ && _loc1_))
                                                      {
                                                         §§push(this.attentionIcon);
                                                      }
                                                      §§goto(addr391);
                                                   }
                                                   addr177:
                                                   §§push(this.saleIcon);
                                                   if(_loc3_ || _loc3_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(!_loc2_)
                                                         {
                                                            §§push(this.saleIcon);
                                                         }
                                                         §§goto(addr583);
                                                      }
                                                      addr204:
                                                      break loop0;
                                                   }
                                                   this.saleIcon.visible = _loc1_ = this._data.saleActive;
                                                   §§pop().includeInLayout = _loc1_;
                                                   if(_loc3_)
                                                   {
                                                      §§goto(addr204);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr379);
                                                   }
                                                }
                                                §§push(this.attentionIcon);
                                                §§push(this._data.saleActive);
                                                if(_loc3_)
                                                {
                                                   §§push(!§§pop());
                                                }
                                                §§pop().visible = _loc1_ = §§pop();
                                                §§pop().includeInLayout = _loc1_;
                                                if(_loc3_)
                                                {
                                                   §§goto(addr177);
                                                }
                                                else
                                                {
                                                   addr225:
                                                   this.progressTimer.data = this._data.timerVo;
                                                   addr223:
                                                   if(!(_loc3_ || _loc3_))
                                                   {
                                                      break;
                                                   }
                                                   addr236:
                                                   §§push(this.infoText);
                                                   if(_loc2_ && _loc2_)
                                                   {
                                                   }
                                                   §§goto(addr250);
                                                }
                                             }
                                             else
                                             {
                                                addr314:
                                                §§push(this._data);
                                                if(!(_loc2_ && _loc3_))
                                                {
                                                   §§push(§§pop().collectedVC);
                                                   if(!_loc2_)
                                                   {
                                                      §§push(0);
                                                      if(_loc3_)
                                                      {
                                                         if(§§pop() > §§pop())
                                                         {
                                                            if(!(_loc2_ && _loc2_))
                                                            {
                                                               §§push(this.vcAmount);
                                                               if(!(_loc2_ && _loc2_))
                                                               {
                                                                  addr358:
                                                                  this.vcAmount.includeInLayout = _loc1_ = true;
                                                                  addr361:
                                                                  §§pop().visible = _loc1_;
                                                                  if(_loc3_ || _loc1_)
                                                                  {
                                                                     §§goto(addr369);
                                                                  }
                                                                  §§goto(addr391);
                                                                  addr357:
                                                                  addr356:
                                                                  addr355:
                                                                  addr353:
                                                               }
                                                               §§goto(addr371);
                                                            }
                                                            addr463:
                                                            §§push(this.ppAmount);
                                                            if(!(_loc2_ && _loc1_))
                                                            {
                                                               §§goto(addr472);
                                                            }
                                                            §§goto(addr485);
                                                         }
                                                         §§goto(addr379);
                                                      }
                                                      addr455:
                                                      if(§§pop() > §§pop())
                                                      {
                                                         if(_loc3_ || _loc2_)
                                                         {
                                                            §§goto(addr463);
                                                         }
                                                         §§goto(addr610);
                                                      }
                                                      §§goto(addr498);
                                                   }
                                                   addr452:
                                                   §§push(0);
                                                   if(_loc3_)
                                                   {
                                                      §§goto(addr455);
                                                   }
                                                   if(§§pop() > §§pop())
                                                   {
                                                      if(!(_loc2_ && _loc3_))
                                                      {
                                                         §§goto(addr583);
                                                      }
                                                      §§goto(addr610);
                                                   }
                                                   §§goto(addr391);
                                                }
                                                §§push(§§pop().collectedPP);
                                                if(!_loc2_)
                                                {
                                                   §§goto(addr452);
                                                }
                                             }
                                             §§goto(addr452);
                                             §§push(0);
                                          }
                                          break loop0;
                                       }
                                       if(§§pop())
                                       {
                                          if(!_loc2_)
                                          {
                                             §§goto(addr250);
                                             §§push(this.infoText);
                                          }
                                          §§goto(addr391);
                                       }
                                       §§goto(addr261);
                                    case 1:
                                       §§push(this.infoText);
                                       if(_loc3_)
                                       {
                                          §§goto(addr109);
                                       }
                                       §§goto(addr126);
                                    case 2:
                                       §§push(this.progressTimer);
                                       if(_loc3_ || _loc3_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc3_ || _loc1_)
                                             {
                                                §§goto(addr223);
                                             }
                                             §§goto(addr261);
                                          }
                                          §§goto(addr236);
                                       }
                                       §§goto(addr225);
                                    case 3:
                                       §§push(this.vcAmount);
                                       if(_loc3_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc3_)
                                             {
                                                §§push(this.vcAmount);
                                                if(!_loc2_)
                                                {
                                                   §§push(this.vcAmount);
                                                   if(!_loc2_)
                                                   {
                                                      §§push(false);
                                                      if(!(_loc2_ && Boolean(this)))
                                                      {
                                                         §§push(§§pop());
                                                         if(!_loc2_)
                                                         {
                                                            _loc1_ = §§pop();
                                                            if(_loc3_)
                                                            {
                                                               §§pop().includeInLayout = §§pop();
                                                               if(_loc3_ || _loc1_)
                                                               {
                                                                  §§push(_loc1_);
                                                                  if(!(_loc2_ && _loc3_))
                                                                  {
                                                                     if(!_loc2_)
                                                                     {
                                                                        §§pop().visible = §§pop();
                                                                        if(_loc3_)
                                                                        {
                                                                           §§goto(addr314);
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr361);
                                                            }
                                                            §§goto(addr358);
                                                         }
                                                         §§goto(addr357);
                                                      }
                                                      §§goto(addr356);
                                                   }
                                                   §§goto(addr355);
                                                }
                                                §§goto(addr371);
                                             }
                                             §§goto(addr134);
                                          }
                                          §§goto(addr379);
                                       }
                                       §§goto(addr353);
                                 }
                                 §§push(this._data);
                                 if(_loc2_)
                                 {
                                    continue;
                                 }
                                 §§goto(addr314);
                              }
                              addr691:
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr709);
                              }
                              else
                              {
                                 §§goto(addr699);
                                 §§push(SUCCESS);
                              }
                              §§goto(addr701);
                           }
                           §§push(_loc1_);
                           if(_loc3_ || Boolean(this))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc2_)
                                 {
                                    §§goto(addr664);
                                 }
                                 §§goto(addr709);
                              }
                              else
                              {
                                 §§push(RUNNING_INFO);
                                 if(!_loc2_)
                                 {
                                    §§push(_loc1_);
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§goto(addr691);
                                    }
                                 }
                                 §§goto(addr699);
                              }
                           }
                           §§goto(addr699);
                        }
                        §§push(2);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr709);
                     }
                     addr67:
                  }
                  return;
               }
               §§goto(addr67);
            }
            this._isDirty = false;
            if(_loc3_)
            {
            }
            §§goto(addr67);
         }
         this.header.text = LocaUtils.getString("rcl.misc.rentCollector","rcl.misc.rentCollector.name.capital");
         §§goto(addr67);
      }
      
      public function set data(param1:RentCollectorSideMenuVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
               }
               addr33:
               this._isDirty = true;
               var _loc2_:* = this._data.currentState;
               if(!_loc4_)
               {
                  §§push(IDLE_INFO);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(_loc2_);
                     if(_loc3_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_ || Boolean(param1))
                           {
                              §§push(0);
                              if(_loc4_)
                              {
                                 addr148:
                              }
                           }
                        }
                        else
                        {
                           §§push(HIRE_INFO);
                           if(_loc3_ || Boolean(param1))
                           {
                              §§push(_loc2_);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       §§push(1);
                                       if(!_loc4_)
                                       {
                                          §§goto(addr148);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(RUNNING_INFO);
                                    if(_loc4_ && Boolean(_loc2_))
                                    {
                                    }
                                 }
                              }
                           }
                           §§push(_loc2_);
                           if(_loc3_)
                           {
                           }
                           addr169:
                           if(§§pop() === §§pop())
                           {
                              addr170:
                              §§push(3);
                              if(_loc4_ && _loc3_)
                              {
                              }
                           }
                           else
                           {
                              §§push(4);
                           }
                        }
                        addr190:
                        switch(§§pop())
                        {
                           case 0:
                              setStyle("skinClass",RentCollectorIdleInfoSkin);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 break;
                              }
                              addr62:
                              break;
                           case 1:
                              setStyle("skinClass",RentCollectorHireInfoSkin);
                              if(_loc3_ || Boolean(_loc2_))
                              {
                                 §§goto(addr62);
                              }
                              break;
                           case 3:
                              setStyle("skinClass",RentCollectorSuccessSkin);
                              if(_loc4_)
                              {
                              }
                              break;
                           default:
                              break;
                           case 2:
                              setStyle("skinClass",RentCollectorRunningInfoSkin);
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 break;
                              }
                        }
                        invalidateProperties();
                     }
                     if(§§pop() === §§pop())
                     {
                        if(_loc4_)
                        {
                        }
                        §§goto(addr190);
                     }
                     else
                     {
                        §§push(SUCCESS);
                     }
                     §§goto(addr170);
                  }
                  §§goto(addr169);
                  §§push(_loc2_);
               }
               §§push(2);
               if(_loc4_)
               {
               }
               §§goto(addr190);
               addr36:
            }
            return;
         }
         this._data = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§goto(addr33);
         }
         §§goto(addr36);
      }
   }
}

