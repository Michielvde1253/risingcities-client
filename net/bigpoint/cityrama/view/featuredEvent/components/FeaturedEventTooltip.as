package net.bigpoint.cityrama.view.featuredEvent.components
{
   import net.bigpoint.cityrama.model.featuredEvent.vo.FeaturedEventSideMenuVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.featuredEvent.skins.FeaturedEventMultipleTooltipSkin;
   import net.bigpoint.cityrama.view.featuredEvent.skins.FeaturedEventSingleTooltipSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.List;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class FeaturedEventTooltip extends SkinnableComponent
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && FeaturedEventTooltip))
      {
         _skinParts = {
            "infoText":false,
            "header":true,
            "progressTimer":false,
            "headerIcon":true,
            "multipleEventList":false
         };
      }
      
      public var header:LocaLabel;
      
      public var headerIcon:BriskImageDynaLib;
      
      public var infoText:LocaLabel;
      
      public var progressTimer:TimerBarComponent;
      
      public var multipleEventList:List;
      
      private var _data:FeaturedEventSideMenuVo;
      
      private var _isDirty:Boolean;
      
      public function FeaturedEventTooltip()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.commitProperties();
            if(!(_loc3_ && _loc3_))
            {
               §§push(this._data);
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           §§pop();
                           if(!(_loc3_ && _loc2_))
                           {
                              §§push(this._isDirty);
                              if(_loc2_ || _loc3_)
                              {
                              }
                              addr130:
                              if(§§pop())
                              {
                                 if(_loc2_ || Boolean(this))
                                 {
                                    addr292:
                                    §§push(this.infoText);
                                    if(!_loc3_)
                                    {
                                       if(§§pop())
                                       {
                                          if(!(_loc3_ && _loc1_))
                                          {
                                             §§push(this.infoText);
                                             if(_loc2_ || _loc1_)
                                             {
                                                §§push(this._data);
                                                if(_loc2_ || _loc1_)
                                                {
                                                   §§push(§§pop().infoText);
                                                   if(!_loc3_)
                                                   {
                                                      §§pop().text = §§pop();
                                                      if(_loc3_ && Boolean(this))
                                                      {
                                                      }
                                                   }
                                                   addr300:
                                                   §§pop().text = §§pop();
                                                   if(_loc2_ || Boolean(this))
                                                   {
                                                   }
                                                   addr325:
                                                   §§push(this.progressTimer);
                                                   if(_loc2_ || _loc2_)
                                                   {
                                                      addr346:
                                                      var _loc1_:*;
                                                      this.progressTimer.visible = _loc1_ = true;
                                                      addr349:
                                                      §§pop().includeInLayout = _loc1_;
                                                      addr363:
                                                      if(_loc2_ || _loc3_)
                                                      {
                                                         addr357:
                                                         §§push(this.progressTimer);
                                                      }
                                                      return;
                                                      addr341:
                                                      addr345:
                                                      addr344:
                                                      addr343:
                                                   }
                                                   §§pop().data = this._data.timerVo;
                                                   §§goto(addr363);
                                                }
                                                addr299:
                                                §§goto(addr300);
                                                §§push(§§pop().infoText);
                                             }
                                          }
                                       }
                                    }
                                    if(§§pop())
                                    {
                                       if(!_loc3_)
                                       {
                                          addr295:
                                          §§push(this.infoText);
                                       }
                                       §§goto(addr357);
                                    }
                                 }
                                 addr257:
                                 §§goto(addr363);
                              }
                              else
                              {
                                 §§push(this._data);
                              }
                              §§goto(addr299);
                              §§push(this._data);
                           }
                           §§push(this.progressTimer);
                           if(_loc2_ || _loc1_)
                           {
                              if(§§pop())
                              {
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr363);
                              }
                              §§goto(addr257);
                           }
                           addr317:
                           if(§§pop())
                           {
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§goto(addr325);
                              }
                              §§goto(addr357);
                           }
                           §§goto(addr363);
                        }
                     }
                     addr65:
                     if(§§pop())
                     {
                        if(_loc2_ || _loc2_)
                        {
                           this._isDirty = false;
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(this.header);
                              if(_loc2_)
                              {
                                 addr103:
                                 if(§§pop())
                                 {
                                    if(!_loc3_)
                                    {
                                       §§push(this.header);
                                    }
                                 }
                                 §§push(this.headerIcon);
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc3_)
                                       {
                                          §§push(this.headerIcon);
                                       }
                                       §§goto(addr257);
                                    }
                                    addr123:
                                    §§push(this._data);
                                    if(_loc2_)
                                    {
                                       §§push(§§pop().wheelRewardsWaiting);
                                       if(!_loc3_)
                                       {
                                          §§goto(addr130);
                                       }
                                       addr261:
                                       if(§§pop())
                                       {
                                          if(!_loc3_)
                                          {
                                             if(this.multipleEventList)
                                             {
                                                if(_loc2_)
                                                {
                                                }
                                             }
                                             addr282:
                                          }
                                       }
                                       else
                                       {
                                          §§push(this.infoText);
                                          if(_loc2_ || _loc2_)
                                          {
                                             §§goto(addr292);
                                          }
                                          §§goto(addr130);
                                       }
                                       §§goto(addr300);
                                    }
                                 }
                                 §§pop().briskDynaVo = this._data.headerIcon;
                                 if(!_loc3_)
                                 {
                                    §§goto(addr123);
                                 }
                                 §§goto(addr357);
                              }
                              §§pop().text = this._data.header;
                              if(_loc2_ || Boolean(this))
                              {
                                 §§goto(addr103);
                              }
                           }
                           §§goto(addr295);
                        }
                        this.multipleEventList.dataProvider = this._data.multipleEventListData;
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§goto(addr282);
                        }
                     }
                     §§goto(addr363);
                  }
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     §§goto(addr65);
                  }
               }
               §§goto(addr261);
               §§push(§§pop().multipleEvents);
            }
            §§push(this.progressTimer);
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr317);
            }
            §§goto(addr341);
         }
         §§push(this.progressTimer);
         if(!(_loc3_ && _loc2_))
         {
            §§push(this.progressTimer);
            if(_loc2_ || _loc2_)
            {
               §§push(false);
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     _loc1_ = §§pop();
                     if(_loc2_)
                     {
                        §§pop().visible = §§pop();
                        if(_loc2_ || _loc3_)
                        {
                           §§push(_loc1_);
                           if(!(_loc3_ && _loc1_))
                           {
                              if(_loc2_)
                              {
                                 §§pop().includeInLayout = §§pop();
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§goto(addr257);
                                 }
                                 else
                                 {
                                    §§goto(addr295);
                                 }
                              }
                           }
                        }
                        §§goto(addr349);
                     }
                     §§goto(addr346);
                  }
                  §§goto(addr345);
               }
               §§goto(addr344);
            }
            §§goto(addr343);
         }
         §§goto(addr300);
      }
      
      public function set data(param1:FeaturedEventSideMenuVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(RandomUtilities.isEqual(param1,this._data));
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this._data = param1;
                     if(!_loc2_)
                     {
                        this._isDirty = true;
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                        addr94:
                        invalidateProperties();
                     }
                     setStyle("skinClass",FeaturedEventMultipleTooltipSkin);
                     addr64:
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr94);
                     }
                  }
                  §§push(this._data.multipleEvents);
               }
            }
            if(§§pop())
            {
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr64);
               }
            }
            else
            {
               setStyle("skinClass",FeaturedEventSingleTooltipSkin);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr94);
               }
            }
         }
      }
   }
}

