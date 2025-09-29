package net.bigpoint.cityrama.model.LocalStorage.vo
{
   public class LocalUserDataVo
   {
      private var _viewedQuests:Vector.<Number>;
      
      private var _viewedPlayfieldItemConfigIds:Vector.<Number>;
      
      private var _viewedFriendListUserIDs:Vector.<Number>;
      
      private var _viewedNewsscreens:Vector.<LocalStorageNewsscreenVO>;
      
      private var _seenFeaturedEvents:Vector.<String>;
      
      private var _showEmergencyZoneLayer:Boolean = true;
      
      private var _lastViewedHeatMap:String = "";
      
      private var _tvCollapsed:Boolean;
      
      private var _inventoryMinimised:Boolean;
      
      private var _lastTimeUpsellWasShown:Number = 0;
      
      private var _lastTimeBonusDayWasShown:Number = 0;
      
      public function LocalUserDataVo(param1:Object = null)
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Object = null;
         var _loc6_:String = null;
         if(!(_loc10_ && Boolean(param1)))
         {
            super();
            if(_loc9_)
            {
               this._viewedQuests = new Vector.<Number>();
               if(_loc9_ || Boolean(this))
               {
                  this._viewedPlayfieldItemConfigIds = new Vector.<Number>();
                  if(!(_loc10_ && Boolean(this)))
                  {
                     if(this._viewedFriendListUserIDs == null)
                     {
                        if(_loc10_ && Boolean(_loc2_))
                        {
                        }
                        addr105:
                        this._seenFeaturedEvents = new Vector.<String>();
                        if(_loc9_ || Boolean(_loc3_))
                        {
                        }
                        addr128:
                        if(param1.viewedQuests != null)
                        {
                           addr132:
                           var _loc7_:* = 0;
                           var _loc8_:* = param1.viewedQuests;
                           loop0:
                           while(true)
                           {
                              §§push(§§hasnext(_loc8_,_loc7_));
                              if(_loc9_ || Boolean(_loc3_))
                              {
                                 if(§§pop())
                                 {
                                    _loc2_ = §§nextvalue(_loc7_,_loc8_);
                                    if(!(_loc10_ && Boolean(this)))
                                    {
                                       this._viewedQuests.push(_loc2_);
                                    }
                                    continue;
                                 }
                                 if(!(_loc10_ && Boolean(param1)))
                                 {
                                    if(_loc9_ || Boolean(_loc2_))
                                    {
                                       if(_loc10_)
                                       {
                                       }
                                       addr267:
                                       §§push(0);
                                       if(!(_loc10_ && Boolean(_loc3_)))
                                       {
                                          addr275:
                                          _loc7_ = §§pop();
                                          if(_loc9_ || Boolean(_loc3_))
                                          {
                                             _loc8_ = param1.viewedFriendListUserIDs;
                                             if(_loc9_ || Boolean(_loc3_))
                                             {
                                                while(true)
                                                {
                                                   §§push(§§hasnext(_loc8_,_loc7_));
                                                   if(_loc9_)
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         if(!_loc10_)
                                                         {
                                                            if(_loc10_ && Boolean(_loc2_))
                                                            {
                                                            }
                                                            addr404:
                                                            _loc8_ = param1.seenFeaturedEvents;
                                                            if(_loc9_)
                                                            {
                                                               while(true)
                                                               {
                                                                  §§push(§§hasnext(_loc8_,_loc7_));
                                                                  break loop0;
                                                               }
                                                               addr431:
                                                               if(_loc9_ || Boolean(_loc3_))
                                                               {
                                                                  addr439:
                                                                  if(param1.showEmergencyZoneLayer != null)
                                                                  {
                                                                     if(!(_loc10_ && Boolean(_loc3_)))
                                                                     {
                                                                        this._showEmergencyZoneLayer = param1.showEmergencyZoneLayer;
                                                                        if(_loc9_)
                                                                        {
                                                                        }
                                                                        addr496:
                                                                        this._inventoryMinimised = param1.inventoryMinimised;
                                                                        if(!_loc10_)
                                                                        {
                                                                           addr502:
                                                                           if(param1.lastTimeUpsellWasShown != null)
                                                                           {
                                                                              if(_loc9_)
                                                                              {
                                                                                 addr508:
                                                                                 this._lastTimeUpsellWasShown = param1.lastTimeUpsellWasShown;
                                                                                 if(_loc9_ || Boolean(_loc3_))
                                                                                 {
                                                                                    addr519:
                                                                                    if(isNaN(this._lastTimeUpsellWasShown))
                                                                                    {
                                                                                       if(_loc10_ && Boolean(this))
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                 }
                                                                              }
                                                                              addr531:
                                                                              this._lastTimeUpsellWasShown = 0;
                                                                              if(_loc10_)
                                                                              {
                                                                              }
                                                                              §§goto(addr575);
                                                                           }
                                                                        }
                                                                        if(param1.lastTimeBonusDayWasShown != null)
                                                                        {
                                                                           if(_loc9_ || Boolean(_loc3_))
                                                                           {
                                                                              this._lastTimeBonusDayWasShown = param1.lastTimeBonusDayWasShown;
                                                                              if(_loc9_ || Boolean(_loc2_))
                                                                              {
                                                                                 addr565:
                                                                                 if(isNaN(this._lastTimeBonusDayWasShown))
                                                                                 {
                                                                                    if(_loc10_)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                        §§goto(addr575);
                                                                     }
                                                                     this._lastTimeBonusDayWasShown = 0;
                                                                     addr575:
                                                                     return;
                                                                  }
                                                               }
                                                               if(param1.lastViewedHeatMap != null)
                                                               {
                                                                  if(!_loc10_)
                                                                  {
                                                                     this._lastViewedHeatMap = param1.lastViewedHeatMap;
                                                                     if(_loc9_)
                                                                     {
                                                                     }
                                                                     §§goto(addr531);
                                                                  }
                                                                  §§goto(addr496);
                                                               }
                                                               if(param1.tvCollapsed != null)
                                                               {
                                                                  if(!_loc10_)
                                                                  {
                                                                     addr474:
                                                                     this._tvCollapsed = param1.tvCollapsed;
                                                                     if(_loc9_ || Boolean(param1))
                                                                     {
                                                                     }
                                                                     §§goto(addr508);
                                                                  }
                                                                  §§goto(addr565);
                                                               }
                                                               if(param1.inventoryMinimised != null)
                                                               {
                                                                  if(_loc9_ || Boolean(_loc3_))
                                                                  {
                                                                     §§goto(addr496);
                                                                  }
                                                                  §§goto(addr519);
                                                               }
                                                               §§goto(addr502);
                                                               addr428:
                                                               addr430:
                                                            }
                                                            while(true)
                                                            {
                                                               this._seenFeaturedEvents.push(_loc6_);
                                                               §§goto(addr428);
                                                            }
                                                            addr424:
                                                         }
                                                      }
                                                      else
                                                      {
                                                         _loc4_ = §§nextvalue(_loc7_,_loc8_);
                                                         if(!(_loc9_ || Boolean(param1)))
                                                         {
                                                            continue;
                                                         }
                                                      }
                                                   }
                                                   break;
                                                }
                                                loop4:
                                                while(true)
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(_loc9_)
                                                      {
                                                      }
                                                      §§goto(addr430);
                                                   }
                                                   else
                                                   {
                                                      _loc5_ = §§nextvalue(_loc7_,_loc8_);
                                                      if(_loc9_)
                                                      {
                                                         this._viewedNewsscreens.push(new LocalStorageNewsscreenVO(_loc5_));
                                                      }
                                                      while(true)
                                                      {
                                                         §§push(§§hasnext(_loc8_,_loc7_));
                                                         if(_loc10_)
                                                         {
                                                            break loop0;
                                                         }
                                                         continue loop4;
                                                      }
                                                      addr377:
                                                   }
                                                }
                                                addr319:
                                                addr380:
                                             }
                                             while(true)
                                             {
                                                this._viewedFriendListUserIDs.push(_loc4_);
                                                §§goto(addr319);
                                             }
                                          }
                                          addr358:
                                          _loc8_ = param1.viewedNewsscreens;
                                          §§goto(addr377);
                                       }
                                       addr355:
                                       _loc7_ = §§pop();
                                       if(!_loc10_)
                                       {
                                          §§goto(addr358);
                                       }
                                       if(!_loc10_)
                                       {
                                          addr389:
                                          if(param1.seenFeaturedEvents != null)
                                          {
                                             if(!_loc10_)
                                             {
                                                addr396:
                                                _loc7_ = 0;
                                                if(_loc9_ || Boolean(_loc3_))
                                                {
                                                   §§goto(addr404);
                                                }
                                                §§goto(addr431);
                                             }
                                          }
                                          §§goto(addr439);
                                       }
                                       §§goto(addr496);
                                    }
                                    if(!(_loc10_ && Boolean(param1)))
                                    {
                                       addr341:
                                       if(param1.viewedNewsscreens != null)
                                       {
                                          if(_loc9_ || Boolean(_loc3_))
                                          {
                                             §§push(0);
                                             if(!_loc10_)
                                             {
                                                §§goto(addr355);
                                             }
                                             §§goto(addr396);
                                          }
                                          §§goto(addr431);
                                       }
                                       §§goto(addr389);
                                    }
                                    §§goto(addr502);
                                 }
                                 if(!_loc10_)
                                 {
                                    §§goto(addr355);
                                 }
                                 §§goto(addr404);
                              }
                              break;
                           }
                           while(true)
                           {
                              if(!§§pop())
                              {
                                 §§goto(addr431);
                              }
                              else
                              {
                                 _loc6_ = §§nextvalue(_loc7_,_loc8_);
                                 if(_loc10_ && Boolean(param1))
                                 {
                                    continue;
                                 }
                                 §§goto(addr424);
                              }
                           }
                        }
                        if(param1.viewedPlayfieldItemConfigIds != null)
                        {
                           if(_loc9_ || Boolean(param1))
                           {
                              §§push(0);
                              if(_loc9_ || Boolean(_loc2_))
                              {
                                 _loc7_ = §§pop();
                                 if(!(_loc10_ && Boolean(param1)))
                                 {
                                    _loc8_ = param1.viewedPlayfieldItemConfigIds;
                                    if(_loc9_ || Boolean(_loc2_))
                                    {
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc8_,_loc7_));
                                          if(_loc9_)
                                          {
                                             if(!§§pop())
                                             {
                                                if(!(_loc10_ && Boolean(_loc3_)))
                                                {
                                                   if(!_loc10_)
                                                   {
                                                      if(_loc9_ || Boolean(this))
                                                      {
                                                      }
                                                   }
                                                }
                                                §§goto(addr431);
                                             }
                                             else
                                             {
                                                _loc3_ = §§nextvalue(_loc7_,_loc8_);
                                                if(!(_loc9_ || Boolean(_loc2_)))
                                                {
                                                   continue;
                                                }
                                             }
                                          }
                                          §§goto(addr380);
                                       }
                                       addr239:
                                    }
                                    while(true)
                                    {
                                       this._viewedPlayfieldItemConfigIds.push(_loc3_);
                                       §§goto(addr239);
                                    }
                                 }
                                 §§goto(addr355);
                              }
                              §§goto(addr275);
                           }
                           §§goto(addr474);
                        }
                        if(param1.viewedFriendListUserIDs != null)
                        {
                           if(_loc9_)
                           {
                              §§goto(addr267);
                           }
                        }
                        §§goto(addr341);
                     }
                     addr81:
                     if(this._viewedNewsscreens == null)
                     {
                        if(_loc9_)
                        {
                        }
                     }
                  }
                  this._viewedNewsscreens = new Vector.<LocalStorageNewsscreenVO>();
                  if(_loc10_ && Boolean(_loc3_))
                  {
                  }
                  §§goto(addr128);
               }
               if(!this._seenFeaturedEvents)
               {
                  if(!_loc10_)
                  {
                     §§goto(addr105);
                  }
               }
            }
            if(param1 != null)
            {
               if(!(_loc10_ && Boolean(_loc2_)))
               {
                  §§goto(addr105);
               }
               §§goto(addr132);
            }
            §§goto(addr531);
         }
         this._viewedFriendListUserIDs = new Vector.<Number>();
         if(!_loc10_)
         {
            §§goto(addr81);
         }
         §§goto(addr105);
      }
      
      public function get viewedQuests() : Vector.<Number>
      {
         return this._viewedQuests;
      }
      
      public function set viewedQuests(param1:Vector.<Number>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._viewedQuests = param1;
         }
      }
      
      public function get viewedPlayfieldItemConfigIds() : Vector.<Number>
      {
         return this._viewedPlayfieldItemConfigIds;
      }
      
      public function set viewedPlayfieldItemConfigIds(param1:Vector.<Number>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._viewedPlayfieldItemConfigIds = param1;
         }
      }
      
      public function get viewedFriendListUserIDs() : Vector.<Number>
      {
         return this._viewedFriendListUserIDs;
      }
      
      public function set viewedFriendListUserIDs(param1:Vector.<Number>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._viewedFriendListUserIDs = param1;
         }
      }
      
      public function get viewedNewsscreens() : Vector.<LocalStorageNewsscreenVO>
      {
         return this._viewedNewsscreens;
      }
      
      public function set viewedNewsscreens(param1:Vector.<LocalStorageNewsscreenVO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._viewedNewsscreens = param1;
         }
      }
      
      public function get showEmergencyZoneLayer() : Boolean
      {
         return this._showEmergencyZoneLayer;
      }
      
      public function set showEmergencyZoneLayer(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && param1))
         {
            this._showEmergencyZoneLayer = param1;
         }
      }
      
      public function get lastViewedHeatMap() : String
      {
         return this._lastViewedHeatMap;
      }
      
      public function set lastViewedHeatMap(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._lastViewedHeatMap = param1;
         }
      }
      
      public function get tvCollapsed() : Boolean
      {
         return this._tvCollapsed;
      }
      
      public function set tvCollapsed(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._tvCollapsed = param1;
         }
      }
      
      public function get inventoryMinimised() : Boolean
      {
         return this._inventoryMinimised;
      }
      
      public function set inventoryMinimised(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._inventoryMinimised = param1;
         }
      }
      
      public function get seenFeaturedEvents() : Vector.<String>
      {
         return this._seenFeaturedEvents;
      }
      
      public function set seenFeaturedEvents(param1:Vector.<String>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._seenFeaturedEvents = param1;
         }
      }
      
      public function get lastTimeUpsellWasShown() : Number
      {
         return this._lastTimeUpsellWasShown;
      }
      
      public function set lastTimeUpsellWasShown(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._lastTimeUpsellWasShown = param1;
         }
      }
      
      public function get lastTimeBonusDayWasShown() : Number
      {
         return this._lastTimeBonusDayWasShown;
      }
      
      public function set lastTimeBonusDayWasShown(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._lastTimeBonusDayWasShown = param1;
         }
      }
   }
}

