package net.bigpoint.cityrama.view.common.components
{
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class RewardItemComponent extends SkinnableComponent
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         _skinParts = {
            "stickyTape":false,
            "item":true,
            "pricingBg":true,
            "cardBoardGfx":true,
            "pricingIcon":false,
            "labelDisplay":true,
            "buffMultiplier":false,
            "qualityBadge":false,
            "newIcon":false
         };
      }
      
      public var cardBoardGfx:BriskImageDynaLib;
      
      public var stickyTape:BriskMCDynaLib;
      
      public var labelDisplay:LocaLabel;
      
      public var pricingIcon:BriskImageDynaLib;
      
      public var pricingBg:BriskImageDynaLib;
      
      public var newIcon:BriskImageDynaLib;
      
      public var item:BriskImageDynaLib;
      
      public var qualityBadge:BriskImageDynaLib;
      
      public var buffMultiplier:BriskImageDynaLib;
      
      public var showBottomPaper:Boolean = true;
      
      private var _data:RewardItemComponentVo;
      
      private var _dataDirty:Boolean;
      
      private var _oldStyle:String;
      
      private var _styleDirty:Boolean;
      
      public function RewardItemComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      public function set data(param1:RewardItemComponentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
                  this._data = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr64);
         }
         this._dataDirty = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.setCardBoard();
            if(_loc2_)
            {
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
            if(!_loc3_)
            {
               §§push(this._dataDirty);
               if(!(_loc3_ && _loc1_))
               {
                  if(§§pop())
                  {
                     if(_loc2_ || _loc3_)
                     {
                        this._dataDirty = false;
                        if(_loc2_)
                        {
                           §§push(this.labelDisplay);
                           if(_loc2_)
                           {
                              addr299:
                              if(§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    §§push(this.labelDisplay);
                                    if(!_loc3_)
                                    {
                                       §§push(this._data.price);
                                       if(_loc2_)
                                       {
                                          §§pop().text = §§pop();
                                          if(_loc2_ || _loc1_)
                                          {
                                             §§push(this.labelDisplay);
                                             if(!_loc3_)
                                             {
                                                §§push(§§pop().text == "0");
                                                if(_loc2_ || _loc1_)
                                                {
                                                   §§push(§§pop());
                                                   if(_loc2_ || _loc3_)
                                                   {
                                                      addr112:
                                                      if(!§§pop())
                                                      {
                                                         if(_loc3_)
                                                         {
                                                         }
                                                         addr565:
                                                         if(!§§pop())
                                                         {
                                                            if(!_loc3_)
                                                            {
                                                               addr582:
                                                               §§push(this.stickyTape);
                                                               if(_loc2_ || Boolean(this))
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc3_)
                                                                     {
                                                                     }
                                                                     addr632:
                                                                     this.pricingBg.includeInLayout = this.pricingBg.visible = false;
                                                                     addr630:
                                                                     if(_loc2_ || Boolean(this))
                                                                     {
                                                                        addr671:
                                                                        §§push(this.pricingIcon);
                                                                        if(_loc2_)
                                                                        {
                                                                           addr659:
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc2_)
                                                                              {
                                                                                 addr662:
                                                                                 §§push(this.pricingIcon);
                                                                              }
                                                                           }
                                                                        }
                                                                        var _loc1_:*;
                                                                        this.pricingIcon.visible = _loc1_ = false;
                                                                        §§pop().includeInLayout = _loc1_;
                                                                     }
                                                                  }
                                                                  addr593:
                                                                  §§push(this.labelDisplay);
                                                                  if(_loc2_ || Boolean(this))
                                                                  {
                                                                     addr602:
                                                                     if(§§pop())
                                                                     {
                                                                        if(!_loc3_)
                                                                        {
                                                                           addr605:
                                                                           §§push(this.labelDisplay);
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               §§pop().includeInLayout = this.stickyTape.visible = false;
                                                               if(_loc2_)
                                                               {
                                                                  §§goto(addr593);
                                                               }
                                                               §§goto(addr662);
                                                            }
                                                            §§goto(addr582);
                                                            §§push(this.stickyTape);
                                                         }
                                                      }
                                                      §§push(§§pop());
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(_loc3_ && _loc2_)
                                                      {
                                                      }
                                                      addr141:
                                                      §§push(§§pop());
                                                      if(_loc2_ || _loc1_)
                                                      {
                                                      }
                                                      addr521:
                                                      if(§§pop())
                                                      {
                                                         if(!_loc3_)
                                                         {
                                                            addr526:
                                                            this.buffMultiplier.briskDynaVo = this._data.buffGfxVo;
                                                            if(_loc3_ && _loc2_)
                                                            {
                                                            }
                                                            §§goto(addr593);
                                                         }
                                                         §§goto(addr582);
                                                      }
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc3_ && Boolean(this)))
                                                      {
                                                         §§push(this.labelDisplay);
                                                         if(_loc3_)
                                                         {
                                                         }
                                                      }
                                                      addr394:
                                                      §§push(this._data);
                                                      if(_loc2_ || _loc2_)
                                                      {
                                                         if(§§pop().priceIconVo)
                                                         {
                                                            if(!_loc3_)
                                                            {
                                                               addr407:
                                                               §§push(this.pricingIcon);
                                                               if(_loc3_ && _loc3_)
                                                               {
                                                               }
                                                               §§goto(addr659);
                                                            }
                                                            §§goto(addr582);
                                                         }
                                                         addr427:
                                                         §§push(this.qualityBadge);
                                                         if(!_loc3_)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc2_)
                                                               {
                                                                  §§push(this.qualityBadge);
                                                                  if(_loc2_)
                                                                  {
                                                                     §§push(this.qualityBadge);
                                                                     §§push(this._data.qualityBadge == null);
                                                                     if(_loc2_)
                                                                     {
                                                                        §§push(!§§pop());
                                                                     }
                                                                     §§pop().visible = _loc1_ = §§pop();
                                                                     §§pop().includeInLayout = _loc1_;
                                                                     if(!(_loc3_ && _loc1_))
                                                                     {
                                                                        §§push(this._data);
                                                                        if(_loc2_ || Boolean(this))
                                                                        {
                                                                           addr470:
                                                                           if(§§pop().qualityBadge)
                                                                           {
                                                                              if(_loc2_)
                                                                              {
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr630);
                                                                  }
                                                               }
                                                               §§goto(addr582);
                                                            }
                                                            addr482:
                                                            §§push(this.buffMultiplier);
                                                            if(_loc2_)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(!(_loc3_ && Boolean(this)))
                                                                  {
                                                                     §§push(this.buffMultiplier);
                                                                     if(_loc2_)
                                                                     {
                                                                     }
                                                                     §§goto(addr526);
                                                                  }
                                                               }
                                                            }
                                                            this.buffMultiplier.visible = _loc1_ = this._data.showBuff;
                                                            §§pop().includeInLayout = _loc1_;
                                                            if(!(_loc3_ && _loc2_))
                                                            {
                                                               §§push(this._data);
                                                            }
                                                            this.checkStyle();
                                                            if(!_loc3_)
                                                            {
                                                               this._styleDirty = false;
                                                               if(!(_loc3_ && _loc2_))
                                                               {
                                                                  addr563:
                                                                  §§goto(addr565);
                                                                  §§push(this.showBottomPaper);
                                                               }
                                                            }
                                                            §§goto(addr593);
                                                         }
                                                         §§pop().briskDynaVo = this._data.qualityBadge;
                                                         if(_loc2_)
                                                         {
                                                            §§goto(addr482);
                                                         }
                                                      }
                                                      §§push(§§pop().showBuff);
                                                      if(_loc2_)
                                                      {
                                                         §§goto(addr521);
                                                      }
                                                      §§goto(addr565);
                                                   }
                                                   else
                                                   {
                                                      §§push(this.pricingIcon);
                                                      if(_loc2_ || _loc3_)
                                                      {
                                                         addr232:
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc3_ && _loc2_))
                                                            {
                                                               §§push(this.pricingIcon);
                                                               if(_loc2_)
                                                               {
                                                                  §§push(this.pricingIcon);
                                                                  if(_loc2_)
                                                                  {
                                                                     §§push(true);
                                                                     if(!(_loc3_ && _loc1_))
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(!(_loc3_ && _loc1_))
                                                                        {
                                                                           _loc1_ = §§pop();
                                                                           if(!(_loc3_ && _loc2_))
                                                                           {
                                                                              addr272:
                                                                              §§pop().includeInLayout = §§pop();
                                                                              if(_loc2_ || _loc1_)
                                                                              {
                                                                                 §§push(_loc1_);
                                                                                 if(!(_loc3_ && _loc1_))
                                                                                 {
                                                                                    if(!_loc3_)
                                                                                    {
                                                                                       §§pop().visible = §§pop();
                                                                                       if(_loc3_ && _loc2_)
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr394);
                                                                                    }
                                                                                    addr391:
                                                                                    §§pop().includeInLayout = §§pop();
                                                                                    if(_loc2_)
                                                                                    {
                                                                                       §§goto(addr394);
                                                                                    }
                                                                                    §§goto(addr526);
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                        §§goto(addr671);
                                                                     }
                                                                     addr361:
                                                                     §§push(§§pop());
                                                                     if(_loc2_)
                                                                     {
                                                                        _loc1_ = §§pop();
                                                                        if(!(_loc3_ && _loc2_))
                                                                        {
                                                                           §§pop().visible = §§pop();
                                                                           if(_loc2_ || _loc1_)
                                                                           {
                                                                              addr380:
                                                                              §§push(_loc1_);
                                                                              if(!(_loc3_ && _loc2_))
                                                                              {
                                                                                 addr388:
                                                                                 if(!_loc3_)
                                                                                 {
                                                                                    §§goto(addr391);
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr671);
                                                                  }
                                                                  addr351:
                                                                  §§push(this._data.priceIconVo == null);
                                                                  if(_loc2_)
                                                                  {
                                                                     addr358:
                                                                     §§push(!§§pop());
                                                                     if(_loc2_)
                                                                     {
                                                                     }
                                                                     §§goto(addr671);
                                                                  }
                                                                  §§goto(addr361);
                                                               }
                                                               addr342:
                                                               §§push(this.pricingIcon);
                                                               if(_loc2_ || _loc3_)
                                                               {
                                                                  §§goto(addr351);
                                                               }
                                                               §§goto(addr671);
                                                            }
                                                            §§goto(addr662);
                                                         }
                                                      }
                                                   }
                                                   §§pop().briskDynaVo = this._data.priceIconVo;
                                                   if(!(_loc3_ && Boolean(this)))
                                                   {
                                                      §§goto(addr427);
                                                   }
                                                   §§goto(addr482);
                                                }
                                                §§pop();
                                                if(!(_loc3_ && _loc2_))
                                                {
                                                   §§push(this._data);
                                                   if(_loc2_)
                                                   {
                                                      §§push(§§pop().useNew);
                                                      if(_loc3_ && _loc2_)
                                                      {
                                                      }
                                                      §§goto(addr141);
                                                   }
                                                   §§goto(addr470);
                                                }
                                                §§goto(addr407);
                                             }
                                             addr102:
                                             §§push(§§pop().text == "-1");
                                             if(_loc2_ || _loc1_)
                                             {
                                                §§goto(addr112);
                                             }
                                             §§goto(addr141);
                                          }
                                          addr623:
                                          §§push(this.pricingBg);
                                          if(_loc2_)
                                          {
                                             if(§§pop())
                                             {
                                                if(!_loc3_)
                                                {
                                                   §§goto(addr630);
                                                }
                                             }
                                             §§goto(addr671);
                                          }
                                          §§goto(addr632);
                                       }
                                       addr165:
                                       §§pop().text = §§pop();
                                       if(_loc3_ && Boolean(this))
                                       {
                                       }
                                       §§goto(addr394);
                                    }
                                    §§goto(addr165);
                                    §§push(LocaUtils.getString("rcl.booklayer.levelUp","rcl.booklayer.levelUp.new.capital"));
                                 }
                              }
                              §§push(this.newIcon);
                              if(!_loc3_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc3_)
                                    {
                                    }
                                    §§goto(addr394);
                                 }
                                 addr319:
                                 §§push(this.pricingIcon);
                                 if(!_loc3_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          addr338:
                                          §§push(this.pricingIcon);
                                          if(!_loc3_)
                                          {
                                             §§goto(addr342);
                                          }
                                          §§goto(addr671);
                                       }
                                       §§goto(addr605);
                                    }
                                    §§goto(addr427);
                                 }
                                 §§goto(addr659);
                              }
                              addr308:
                              §§pop().visible = this._data.useNew;
                              if(!(_loc3_ && _loc2_))
                              {
                                 §§goto(addr319);
                              }
                              §§goto(addr407);
                           }
                           §§pop().includeInLayout = this.labelDisplay.visible = false;
                           if(_loc2_ || _loc2_)
                           {
                              §§goto(addr623);
                           }
                        }
                        §§goto(addr308);
                        §§push(this.newIcon);
                     }
                     §§push(this._styleDirty);
                     if(!(_loc3_ && _loc1_))
                     {
                        if(§§pop())
                        {
                           if(!_loc3_)
                           {
                              §§goto(addr482);
                           }
                           §§goto(addr582);
                        }
                        §§goto(addr563);
                     }
                     §§goto(addr565);
                  }
                  return;
               }
               §§pop();
               if(_loc2_ || _loc2_)
               {
                  §§push(this.labelDisplay);
                  if(!_loc3_)
                  {
                     §§goto(addr102);
                  }
                  §§goto(addr602);
               }
               §§goto(addr338);
            }
            §§goto(addr427);
            §§push(this.qualityBadge);
         }
         §§push(this.pricingIcon);
         if(!_loc3_)
         {
            §§push(this.pricingIcon);
            if(!_loc3_)
            {
               §§push(false);
               if(_loc2_)
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     _loc1_ = §§pop();
                     if(!(_loc3_ && _loc1_))
                     {
                        §§pop().includeInLayout = §§pop();
                        if(_loc2_)
                        {
                           §§push(_loc1_);
                           if(_loc2_ || _loc3_)
                           {
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§pop().visible = §§pop();
                                 if(_loc3_ && _loc3_)
                                 {
                                 }
                                 §§goto(addr593);
                              }
                              §§goto(addr391);
                           }
                           §§goto(addr388);
                        }
                        §§goto(addr380);
                     }
                     else
                     {
                        §§goto(addr272);
                     }
                  }
                  §§goto(addr671);
               }
               §§goto(addr358);
            }
            §§goto(addr671);
         }
         else
         {
            §§goto(addr232);
         }
      }
      
      private function setCardBoard() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(this._data)
            {
               if(!_loc2_)
               {
                  §§push(this);
                  §§push(this._data.type + "_");
                  if(!_loc2_)
                  {
                     §§push(§§pop() + this._data.size);
                  }
                  §§pop().styleName = §§pop();
                  if(_loc2_)
                  {
                  }
                  addr65:
                  this._styleDirty = true;
               }
            }
            §§goto(addr68);
         }
         this._oldStyle = styleName.toString();
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr65);
         }
         addr68:
      }
      
      override public function set styleName(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(param1 != super.styleName)
            {
               if(_loc3_)
               {
                  super.styleName = param1;
               }
            }
         }
      }
      
      private function checkStyle() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.cardBoardGfx);
            if(!(_loc1_ && Boolean(this)))
            {
               addr97:
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§push(this.cardBoardGfx);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr91);
                  }
                  addr89:
                  addr91:
                  §§pop().dynaLibName = this.getStyle("bgDynaLibName");
                  if(_loc1_)
                  {
                  }
                  addr117:
                  §§push(this.item);
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr144);
                  }
                  §§pop().briskDynaVo = this._data.itemIconVo;
                  if(!_loc1_)
                  {
                     addr144:
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           addr136:
                           §§push(this.item);
                        }
                     }
                     §§push(this.labelDisplay);
                     if(_loc2_)
                     {
                        if(§§pop())
                        {
                           if(_loc1_)
                           {
                           }
                        }
                        §§goto(addr158);
                     }
                     §§pop().styleName = this.getStyle("priceFontStyle").toString();
                     §§goto(addr158);
                  }
                  addr158:
                  return;
                  §§push(this.cardBoardGfx);
               }
               §§push(this.stickyTape);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(this.stickyTape);
                     }
                     §§goto(addr136);
                  }
                  §§goto(addr117);
               }
               §§pop().visible = this.getStyle("useSticky");
               if(!_loc1_)
               {
                  §§goto(addr91);
               }
               §§goto(addr158);
            }
            §§pop().dynaBmpSourceName = this.getStyle("bgDynaImageName");
            if(!_loc1_)
            {
               §§push(this.cardBoardGfx);
               if(_loc2_ || Boolean(this))
               {
                  if(this.getStyle("bgDynaSwfName") == "null")
                  {
                     if(_loc2_ || _loc2_)
                     {
                        §§push(null);
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(this.getStyle("bgDynaSwfName"));
                  }
                  §§pop().dynaSWFFileName = §§pop();
                  if(!_loc1_)
                  {
                     §§goto(addr89);
                  }
                  §§goto(addr97);
               }
               §§goto(addr91);
            }
         }
         §§goto(addr144);
         §§push(this.labelDisplay);
      }
      
      public function get text() : String
      {
         return this.labelDisplay.text;
      }
      
      public function set text(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.labelDisplay.text = param1;
         }
      }
   }
}

