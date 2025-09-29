package net.bigpoint.cityrama.model.server.vo.server
{
   public class ClientUIDataDTO
   {
      private var _lowTraffic:Boolean = false;
      
      private var _lowGraphicsQuality:Boolean = false;
      
      private var _increasingTips:Boolean = true;
      
      private var _increasingSimbols:Boolean = true;
      
      private var _fasterNotification:Boolean = false;
      
      private var _fullscreenActive:Boolean = false;
      
      private var _soundActive:Boolean = true;
      
      private var _rcVerification:Boolean = false;
      
      private var _viewedPlayfieldItemConfigIds:Vector.<Number>;
      
      private var _viewedQuests:Vector.<Number>;
      
      public function ClientUIDataDTO(param1:Object)
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         if(!(_loc5_ && Boolean(this)))
         {
            super();
            if(_loc4_ || Boolean(param1))
            {
               if(param1.lowTrf)
               {
                  if(!_loc5_)
                  {
                     this._lowTraffic = param1.lowTrf;
                     if(_loc4_)
                     {
                     }
                     addr133:
                     if(param1.hasOwnProperty("soundOn"))
                     {
                        if(_loc4_)
                        {
                           addr139:
                           this._soundActive = param1.soundOn;
                           if(_loc4_)
                           {
                           }
                           addr179:
                           loop0:
                           while(true)
                           {
                              §§push(_loc2_);
                              if(_loc4_ || Boolean(this))
                              {
                                 while(true)
                                 {
                                    if(§§pop() < (param1.vpi as Array).length)
                                    {
                                       this._viewedPlayfieldItemConfigIds.push(param1.vpi[_loc2_]);
                                       if(_loc4_ || Boolean(_loc2_))
                                       {
                                          §§push(_loc2_);
                                          if(_loc5_)
                                          {
                                             continue;
                                          }
                                          §§push(§§pop() + 1);
                                          if(!(_loc5_ && Boolean(param1)))
                                          {
                                             §§push(§§pop());
                                             if(!_loc5_)
                                             {
                                                _loc2_ = §§pop();
                                                if(_loc4_ || Boolean(_loc3_))
                                                {
                                                   continue loop0;
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr260);
                                             }
                                             §§goto(addr308);
                                          }
                                       }
                                       break;
                                    }
                                    if(!(_loc5_ && Boolean(this)))
                                    {
                                       addr238:
                                       if(param1.vq)
                                       {
                                          if(_loc4_)
                                          {
                                             this._viewedQuests = new Vector.<Number>();
                                             if(!_loc5_)
                                             {
                                                addr302:
                                                §§push(0);
                                                if(!(_loc5_ && Boolean(this)))
                                                {
                                                   addr260:
                                                   _loc3_ = §§pop();
                                                   if(_loc4_)
                                                   {
                                                      break;
                                                   }
                                                }
                                                while(§§pop() < (param1.vq as Array).length)
                                                {
                                                   this._viewedQuests.push(param1.vq[_loc3_]);
                                                   if(_loc5_ && Boolean(_loc2_))
                                                   {
                                                   }
                                                }
                                                addr302:
                                             }
                                             break;
                                          }
                                          while(true)
                                          {
                                             §§push(_loc3_);
                                             if(!_loc5_)
                                             {
                                                §§push(§§pop() + 1);
                                             }
                                             break loop0;
                                          }
                                       }
                                       §§goto(addr308);
                                    }
                                    while(true)
                                    {
                                       §§goto(addr302);
                                    }
                                    while(true)
                                    {
                                       §§push(§§pop());
                                       if(_loc4_ || Boolean(_loc2_))
                                       {
                                          break loop0;
                                       }
                                       §§goto(addr302);
                                    }
                                 }
                                 §§goto(addr301);
                              }
                              break;
                           }
                           while(true)
                           {
                              _loc3_ = §§pop();
                              if(!_loc5_)
                              {
                                 §§goto(addr301);
                              }
                              addr308:
                              return;
                           }
                        }
                     }
                     addr152:
                     if(param1.rc)
                     {
                        if(!_loc5_)
                        {
                           this._rcVerification = param1.rc;
                           if(_loc5_)
                           {
                           }
                           §§goto(addr179);
                        }
                        addr176:
                        _loc2_ = 0;
                        §§goto(addr179);
                     }
                     if(param1.vpi)
                     {
                        if(!_loc5_)
                        {
                           this._viewedPlayfieldItemConfigIds = new Vector.<Number>();
                           if(_loc4_)
                           {
                              §§goto(addr176);
                           }
                        }
                        §§goto(addr179);
                     }
                     §§goto(addr238);
                  }
                  addr127:
                  this._fullscreenActive = param1.fsOn;
                  if(_loc4_)
                  {
                     §§goto(addr133);
                  }
                  §§goto(addr152);
               }
               if(param1.lowGq)
               {
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     this._lowGraphicsQuality = param1.lowGq;
                     if(_loc5_ && Boolean(this))
                     {
                     }
                     §§goto(addr139);
                  }
                  §§goto(addr133);
               }
               if(param1.hasOwnProperty("hTips"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                     this._increasingTips = param1.hTips;
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr127);
               }
               if(param1.hasOwnProperty("hFloater"))
               {
                  if(_loc4_)
                  {
                  }
                  §§goto(addr133);
               }
            }
            this._increasingSimbols = param1.hFloater;
            if(_loc5_ && Boolean(_loc2_))
            {
            }
            addr106:
            this._fasterNotification = param1.fastIlayer;
            if(_loc4_ || Boolean(this))
            {
               addr117:
               if(param1.fsOn)
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     §§goto(addr127);
                  }
               }
               §§goto(addr133);
            }
            §§goto(addr139);
         }
         if(param1.fastIlayer)
         {
            if(_loc4_)
            {
               §§goto(addr106);
            }
            §§goto(addr133);
         }
         §§goto(addr117);
      }
      
      public function get lowTraffic() : Boolean
      {
         return this._lowTraffic;
      }
      
      public function set lowTraffic(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._lowTraffic = param1;
         }
      }
      
      public function get lowGraphicsQuality() : Boolean
      {
         return this._lowGraphicsQuality;
      }
      
      public function set lowGraphicsQuality(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._lowGraphicsQuality = param1;
         }
      }
      
      public function get increasingTips() : Boolean
      {
         return this._increasingTips;
      }
      
      public function set increasingTips(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._increasingTips = param1;
         }
      }
      
      public function get increasingSimbols() : Boolean
      {
         return this._increasingSimbols;
      }
      
      public function set increasingSimbols(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._increasingSimbols = param1;
         }
      }
      
      public function get fasterNotification() : Boolean
      {
         return this._fasterNotification;
      }
      
      public function set fasterNotification(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._fasterNotification = param1;
         }
      }
      
      public function get fullscreenActive() : Boolean
      {
         return this._fullscreenActive;
      }
      
      public function set fullscreenActive(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || param1)
         {
            this._fullscreenActive = param1;
         }
      }
      
      public function get soundActive() : Boolean
      {
         return this._soundActive;
      }
      
      public function set soundActive(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._soundActive = param1;
         }
      }
      
      public function get rcVerification() : Boolean
      {
         return this._rcVerification;
      }
      
      public function set rcVerification(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._rcVerification = param1;
         }
      }
      
      public function get viewedPlayfieldItemConfigIds() : Vector.<Number>
      {
         return this._viewedPlayfieldItemConfigIds;
      }
      
      public function set viewedPlayfieldItemConfigIds(param1:Vector.<Number>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._viewedPlayfieldItemConfigIds = param1;
         }
      }
      
      public function get viewedQuest() : Vector.<Number>
      {
         return this._viewedQuests;
      }
      
      public function set viewedQuest(param1:Vector.<Number>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._viewedQuests = param1;
         }
      }
   }
}

