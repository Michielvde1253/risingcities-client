package net.bigpoint.cityrama.model.LocalStorage
{
   import flash.net.SharedObject;
   import net.bigpoint.cityrama.model.LocalStorage.vo.LocalUserDataVo;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuNavigationConstants;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.util.CityramaLogger;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class LocalStorageProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "LocalStorageProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "LocalStorageProxy";
         if(_loc1_ && _loc1_)
         {
         }
         §§goto(addr29);
      }
      
      private static const ADDITIONAL_OPTIONS_STORAGE:String = "OptionsMenuPopupProxy";
      
      addr29:
      
      private const RISINGCITIES:String = "RCLocalData";
      
      private var _playerProxy:PlayerProxy;
      
      private var _userdata:LocalUserDataVo;
      
      private var _storageAdditionalOptionsMenu:SharedObject;
      
      private var _errorAdditionalOptionsMenu:Boolean;
      
      private var _storageMainOptionsMenu:SharedObject;
      
      private var _errorMainOptionsMenu:Boolean;
      
      private var _storageUserData:SharedObject;
      
      private var _errorStorageUserData:Boolean;
      
      public function LocalStorageProxy(param1:String = null, param2:Object = null)
      {
         var proxyName:String;
         var $data:Object;
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc6_ && Boolean(param2)))
         {
            §§pop().§§slot[1] = param1;
            if(_loc5_ || Boolean(param1))
            {
               §§push(§§newactivation());
            }
            try
            {
               addr45:
               this._storageMainOptionsMenu = SharedObject.getLocal(OptionsMenuProxy.NAME);
               if(!(_loc6_ && Boolean(this)))
               {
                  this._storageMainOptionsMenu.data[OptionsMenuNavigationConstants.TOGGLE_ZOOM] = false;
                  if(_loc5_)
                  {
                     this._storageMainOptionsMenu.data[OptionsMenuNavigationConstants.TOGGLE_BASES] = false;
                     if(_loc5_ || Boolean(param2))
                     {
                        try
                        {
                           addr113:
                           this._storageAdditionalOptionsMenu = SharedObject.getLocal(ADDITIONAL_OPTIONS_STORAGE);
                           if(_loc5_ || _loc3_)
                           {
                              this._storageAdditionalOptionsMenu.data[OptionsMenuNavigationConstants.OPTIONS_LIST_DELAY_NOTIFICATION] = false;
                              if(_loc6_ && _loc3_)
                              {
                              }
                           }
                        }
                        catch(e:Error)
                        {
                           if(!(_loc6_ && Boolean(this)))
                           {
                              this._errorAdditionalOptionsMenu = true;
                           }
                           CityramaLogger.logger.fatal("Unable to allocate shared object : " + e.message);
                           try
                           {
                              addr233:
                              this._storageUserData = SharedObject.getLocal(this.RISINGCITIES + this.playerProxy.player.id);
                           }
                           catch(e:Error)
                           {
                              if(!_loc6_)
                              {
                                 this._errorStorageUserData = true;
                              }
                              CityramaLogger.logger.fatal("Unable to allocate shared object : " + e.message);
                           }
                           §§goto(addr278);
                        }
                     }
                     addr187:
                     this._storageAdditionalOptionsMenu.data[OptionsMenuNavigationConstants.OPTIONS_LIST_LOW_QUALITY_GRAPHICS] = false;
                     if(_loc5_ || Boolean(param1))
                     {
                     }
                  }
                  addr201:
                  §§goto(addr233);
               }
               this._storageAdditionalOptionsMenu.data[OptionsMenuNavigationConstants.OPTIONS_LIST_FULLSCREEN_ACTIVE] = false;
               if(_loc5_)
               {
                  this._storageAdditionalOptionsMenu.data[OptionsMenuNavigationConstants.OPTIONS_LIST_RC_VERIFICATION] = false;
                  if(_loc5_)
                  {
                     this._storageAdditionalOptionsMenu.data[OptionsMenuNavigationConstants.OPTIONS_LIST_INCREASING_SIMBOLS] = true;
                     if(!(_loc6_ && _loc3_))
                     {
                        this._storageAdditionalOptionsMenu.data[OptionsMenuNavigationConstants.OPTIONS_LIST_INCREASING_TIPS] = true;
                        if(_loc6_)
                        {
                        }
                     }
                     §§goto(addr187);
                  }
               }
               §§goto(addr201);
            }
            catch(e:Error)
            {
               if(_loc5_ || Boolean(param2))
               {
                  this._errorMainOptionsMenu = true;
               }
               CityramaLogger.logger.fatal("Unable to allocate sharedObject: " + e.message);
               §§goto(addr113);
            }
            addr278:
            return;
         }
         §§pop().§§slot[2] = param2;
         if(_loc5_)
         {
            super(proxyName,$data);
         }
         §§goto(addr45);
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
      }
      
      private function set localData(param1:LocalUserDataVo) : void
      {
         var $data:LocalUserDataVo;
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         $data = param1;
         try
         {
            this.cookie.data.userdata = $data;
            if(!(_loc5_ && Boolean(this)))
            {
               this.cookie.flush();
            }
         }
         catch(e:Error)
         {
            CityramaLogger.logger.fatal("LocalStorageProxy: Unable to flush userdata: " + e.message);
         }
      }
      
      public function get userdata() : LocalUserDataVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._userdata);
            if(!_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_ || _loc2_)
                  {
                  }
               }
               addr44:
               §§push(this._userdata);
            }
            return §§pop();
         }
         this._userdata = this.localData;
         §§goto(addr44);
      }
      
      public function flush() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.localData = this._userdata;
         }
      }
      
      private function get localData() : LocalUserDataVo
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocalUserDataVo = null;
         if(!_loc3_)
         {
            if(this.cookie != null)
            {
               if(!(_loc3_ && _loc3_))
               {
                  if(this.cookie.data.userdata == null)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr57:
                  _loc1_ = new LocalUserDataVo(this.cookie.data.userdata);
               }
            }
            return _loc1_;
         }
         this.cookie.data.userdata = new LocalUserDataVo();
         §§goto(addr57);
      }
      
      private function get cookie() : SharedObject
      {
         try
         {
            return SharedObject.getLocal(this.RISINGCITIES + this.playerProxy.player.id);
         }
         catch(e:Error)
         {
         }
         return null;
      }
      
      private function get playerProxy() : PlayerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._playerProxy);
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr60:
               §§push(this._playerProxy);
            }
            return §§pop();
         }
         this._playerProxy = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         §§goto(addr60);
      }
      
      public function get additionalOptionsCookie() : SharedObject
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            if(!this._errorAdditionalOptionsMenu)
            {
               if(!_loc1_)
               {
                  return this._storageAdditionalOptionsMenu;
               }
            }
         }
         return null;
      }
      
      public function get mainOptionsMenuCookie() : SharedObject
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._errorMainOptionsMenu)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            return null;
         }
         return this._storageMainOptionsMenu;
      }
      
      public function isAdditionalOptionSelected(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            §§push(this._errorAdditionalOptionsMenu);
            if(!(_loc2_ && _loc3_))
            {
               §§push(!§§pop());
               if(_loc3_ || _loc2_)
               {
                  §§push(§§pop());
                  if(_loc3_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(_loc3_ || _loc3_)
                        {
                           §§pop();
                           if(_loc3_ || _loc3_)
                           {
                              §§push(this._storageAdditionalOptionsMenu == null);
                              if(_loc2_ && _loc2_)
                              {
                              }
                           }
                           §§goto(addr132);
                        }
                        §§goto(addr116);
                     }
                     addr83:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr116);
                  }
                  §§goto(addr124);
               }
               §§push(!§§pop());
               if(!_loc2_)
               {
                  §§goto(addr83);
               }
               §§goto(addr116);
            }
            §§pop();
            if(_loc2_)
            {
            }
            §§goto(addr132);
         }
         §§push(this._storageAdditionalOptionsMenu.data[param1] == null);
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr116);
         }
         addr116:
         §§push(!§§pop());
         if(_loc3_ || Boolean(param1))
         {
            addr124:
            if(§§pop())
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr132:
                  return this._storageAdditionalOptionsMenu.data[param1];
               }
            }
            §§push(true);
         }
         return §§pop();
      }
      
      public function isMainOptionSelected(param1:String) : Boolean
      {
         var item:String;
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         item = param1;
         if(_loc4_)
         {
            §§push(this._errorMainOptionsMenu);
            if(_loc4_ || _loc2_)
            {
               §§push(!§§pop());
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(_loc4_ || Boolean(this))
                  {
                     addr72:
                     if(§§pop())
                     {
                        if(_loc4_)
                        {
                           §§pop();
                           if(_loc4_ || _loc2_)
                           {
                              §§push(this._storageMainOptionsMenu == null);
                              if(_loc5_)
                              {
                              }
                           }
                           addr79:
                           §§push(this._storageMainOptionsMenu.data[item] == null);
                        }
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(!_loc5_)
                     {
                        §§pop();
                        if(!_loc5_)
                        {
                           §§goto(addr79);
                        }
                     }
                  }
               }
               addr87:
               if(§§pop())
               {
                  if(_loc4_ || _loc2_)
                  {
                     this._storageMainOptionsMenu.data[item] = true;
                  }
               }
               else
               {
                  §§push(this._errorMainOptionsMenu);
                  if(!_loc5_)
                  {
                     §§push(!§§pop());
                     if(_loc4_)
                     {
                     }
                  }
                  §§push(§§pop());
                  if(!_loc5_)
                  {
                     if(§§pop())
                     {
                        if(_loc4_ || _loc2_)
                        {
                           §§pop();
                           if(_loc4_)
                           {
                              §§push(this._storageMainOptionsMenu == null);
                              if(_loc4_ || _loc2_)
                              {
                              }
                              §§goto(addr220);
                           }
                           addr219:
                           addr220:
                           return §§pop();
                           §§push(true);
                        }
                        §§push(!§§pop());
                        if(_loc4_ || _loc2_)
                        {
                        }
                        addr181:
                        §§pop();
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           addr189:
                           §§push(this._storageMainOptionsMenu.data[item] == null);
                           if(_loc4_)
                           {
                              §§push(!§§pop());
                              if(_loc4_)
                              {
                              }
                              §§goto(addr220);
                           }
                        }
                        §§goto(addr219);
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(!_loc5_)
                     {
                        §§goto(addr181);
                     }
                     §§goto(addr220);
                  }
               }
               if(§§pop())
               {
                  if(!_loc5_)
                  {
                     return this._storageMainOptionsMenu.data[item];
                  }
               }
               §§goto(addr219);
            }
            §§push(!§§pop());
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr72);
            }
            §§goto(addr87);
         }
         try
         {
            this._storageMainOptionsMenu.flush();
            if(_loc5_)
            {
               §§goto(addr189);
            }
            §§goto(addr219);
         }
         catch(e:Error)
         {
            CityramaLogger.logger.fatal("Unable to flush storage: " + e.message);
         }
         §§goto(addr219);
      }
      
      public function flushMainOptions(param1:String, param2:Boolean) : void
      {
         var item:String;
         var value:Boolean;
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc6_)
         {
            §§pop().§§slot[1] = param1;
            §§goto(addr52);
         }
         §§pop().§§slot[2] = param2;
         if(!(_loc6_ && param2))
         {
            if(this._storageMainOptionsMenu != null)
            {
               if(_loc5_ || _loc3_)
               {
                  §§goto(addr52);
               }
            }
            §§goto(addr62);
         }
         addr52:
         if(_loc5_)
         {
            §§push(§§newactivation());
         }
         this._storageMainOptionsMenu.data[item] = value;
         if(_loc5_)
         {
            try
            {
               this._storageMainOptionsMenu.flush();
               addr62:
            }
            catch(e:Error)
            {
               CityramaLogger.logger.fatal("Unable to flush storage: " + e.message);
            }
            §§goto(addr94);
         }
         addr94:
      }
      
      public function get viewedPlayfieldItems() : Vector.<Number>
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.userdata);
            if(_loc1_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§push(this.userdata);
                  }
               }
            }
            return §§pop().viewedPlayfieldItemConfigIds;
         }
         return this.cookie.data.userdata.viewedPlayfieldItemConfigIds;
      }
      
      public function get viewedQuest() : Vector.<Number>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.userdata);
            if(_loc2_ || _loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(this.userdata);
                  }
               }
            }
            return §§pop().viewedQuests;
         }
         return this.cookie.data.userdata.viewedQuests;
      }
      
      public function resetCookies() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.localData = new LocalUserDataVo();
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr40);
         }
         this.cookie.data.userdata = this.localData;
         addr40:
      }
   }
}

