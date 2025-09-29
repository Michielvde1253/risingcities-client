package net.bigpoint.cityrama.model.sound
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.system.ApplicationDomain;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuProxy;
   import net.bigpoint.cityrama.model.preloader.FileRuntimeLoadDynamicServiceProxy;
   import net.bigpoint.cityrama.model.sound.vo.SoundVo;
   import net.bigpoint.util.CityramaLogger;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class SoundProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "SoundProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "SoundProxy";
      }
      
      private var _isBackgroundSoundOff:Boolean;
      
      private var _isSFXOff:Boolean;
      
      private var _backgroundSound:Sound;
      
      private var _soundsSFX:Dictionary;
      
      private var _optionsMenuProxy:OptionsMenuProxy;
      
      private var _flashVarsProxy:FlashVarsProxy;
      
      private var _soundTransform:SoundTransform;
      
      private var _fileRuntimeLoadServiceProxy:FileRuntimeLoadDynamicServiceProxy;
      
      private var _soundFilesLoaded:Boolean;
      
      public function SoundProxy(param1:Object = null)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Array = null;
         var _loc2_:String = null;
         if(!(_loc4_ && _loc3_))
         {
            this._optionsMenuProxy = facade.retrieveProxy(OptionsMenuProxy.NAME) as OptionsMenuProxy;
            if(!(_loc4_ && Boolean(this)))
            {
               this._flashVarsProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
               if(_loc4_ && _loc3_)
               {
               }
               this._fileRuntimeLoadServiceProxy = FileRuntimeLoadDynamicServiceProxy(facade.retrieveProxy(FileRuntimeLoadDynamicServiceProxy.NAME));
               addr83:
               if(!_loc4_)
               {
                  this._soundFilesLoaded = false;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr110:
               if(!this._fileRuntimeLoadServiceProxy.service.libAllReadyLoaded("sounds_sounds"))
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr196);
               }
               §§goto(addr179);
            }
            _loc1_ = ["sounds_sounds"];
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               _loc2_ = "preloadDoneNotification_SoundProxy";
               if(_loc3_)
               {
                  §§push(this._fileRuntimeLoadServiceProxy);
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§push(§§pop().service);
                     if(_loc3_ || Boolean(this))
                     {
                        §§pop().addEventListener(_loc2_,this.soundsReady);
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     addr176:
                     §§pop().checkSWFArrayLoaded(_loc1_,_loc2_);
                  }
                  addr175:
                  §§goto(addr176);
                  §§push(§§pop().service);
               }
               §§goto(addr175);
               §§push(this._fileRuntimeLoadServiceProxy);
            }
            addr179:
            this.isBackgroundSoundOff = OptionsGlobalVariables.getInstance().soundActive;
            if(!(_loc4_ && Boolean(this)))
            {
               this.isSFXOff = OptionsGlobalVariables.getInstance().soundActive;
            }
            §§goto(addr196);
         }
         this._soundsSFX = new Dictionary(true);
         if(_loc3_)
         {
            this._soundTransform = new SoundTransform(this._isSFXOff ? 1 : 0,0);
            if(_loc3_ || _loc3_)
            {
               §§goto(addr83);
            }
            §§goto(addr110);
         }
         addr196:
      }
      
      private function soundsReady(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._soundFilesLoaded = true;
            if(!_loc2_)
            {
               this.setupBackgroundSound();
               if(_loc2_)
               {
               }
               §§goto(addr29);
            }
         }
         this.isBackgroundSoundOff = this.isBackgroundSoundOff;
         addr29:
      }
      
      public function get isBackgroundSoundOff() : Boolean
      {
         return this._isBackgroundSoundOff;
      }
      
      public function set isBackgroundSoundOff(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._isBackgroundSoundOff = param1;
         }
      }
      
      public function get isSFXOff() : Boolean
      {
         return this._isSFXOff;
      }
      
      public function set isSFXOff(param1:Boolean) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:Vector.<SoundVo> = null;
         var _loc3_:SoundVo = null;
         if(!_loc9_)
         {
            this._isSFXOff = param1;
            if(!(_loc9_ && Boolean(this)))
            {
               this._soundTransform = new SoundTransform(this._isSFXOff ? 1 : 0,0);
            }
         }
         for each(_loc2_ in this._soundsSFX)
         {
            if(_loc8_ || Boolean(_loc2_))
            {
               var _loc6_:int = 0;
               if(_loc8_)
               {
                  for each(_loc3_ in _loc2_)
                  {
                     if(!_loc9_)
                     {
                        if(!_loc3_.channel)
                        {
                           continue;
                        }
                        if(!(_loc8_ || Boolean(this)))
                        {
                           continue;
                        }
                     }
                     _loc3_.channel.soundTransform = this._soundTransform;
                  }
               }
            }
         }
      }
      
      private function setupBackgroundSound() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!this._soundFilesLoaded)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            var _loc1_:Class = ApplicationDomain.currentDomain.getDefinition("BackgroundMusic") as Class;
            if(!(_loc3_ && _loc3_))
            {
               this._backgroundSound = new _loc1_();
               if(!(_loc3_ && _loc3_))
               {
                  this.addSFXchannel(this._backgroundSound,"BackgroundMusic",true);
               }
            }
            return;
         }
      }
      
      private function addSFXchannel(param1:Sound, param2:String, param3:Boolean = false) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(_loc6_ || Boolean(this))
         {
            if(!this._soundsSFX[param2])
            {
               if(_loc6_ || Boolean(this))
               {
               }
               §§goto(addr111);
            }
            §§goto(addr48);
         }
         this._soundsSFX[param2] = new Vector.<SoundVo>();
         if(_loc6_ || Boolean(param2))
         {
            addr48:
            §§push(param2 == "ShrubberyDemolish");
            if(_loc6_ || Boolean(param2))
            {
               if(§§pop())
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§pop();
                     §§goto(addr110);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc6_ || param3)
               {
                  §§goto(addr110);
               }
            }
            addr111:
            var _loc4_:SoundVo = new SoundVo();
            _loc4_.type = param2;
            if(_loc6_)
            {
               _loc4_.sound = param1;
               if(_loc6_ || Boolean(param2))
               {
               }
               §§goto(addr160);
            }
            _loc4_.loop = param3;
            if(_loc6_ || param3)
            {
               this._soundsSFX[param2].push(_loc4_);
               if(!(_loc5_ && Boolean(param2)))
               {
                  §§goto(addr160);
               }
            }
            addr160:
            §§push(TweenMax);
            §§push(this._soundsSFX[param2].length * 10);
            if(!(_loc5_ && Boolean(param2)))
            {
               §§push(§§pop() / 1000);
            }
            §§pop().delayedCall(§§pop(),this.startSound,[_loc4_]);
            return;
         }
         addr110:
         if(_loc6_ || Boolean(param2))
         {
            §§push(Vector.<SoundVo>(this._soundsSFX[param2]).length == 0);
            if(!(_loc5_ && Boolean(this)))
            {
               §§push(!§§pop());
            }
         }
      }
      
      private function startSound(param1:SoundVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = 0;
         if(!_loc4_)
         {
            param1.channel = param1.sound.play();
            if(_loc3_ || Boolean(this))
            {
               if(param1.channel)
               {
                  if(_loc4_)
                  {
                  }
                  addr111:
                  return;
                  addr67:
               }
               else
               {
                  §§push(int(this._soundsSFX[param1.type].indexOf(param1)));
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     _loc2_ = §§pop();
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                     addr103:
                     this._soundsSFX[param1.type].splice(_loc2_,1);
                     §§goto(addr111);
                  }
               }
               addr99:
               if(§§pop() != -1)
               {
                  if(!_loc4_)
                  {
                     §§goto(addr103);
                  }
               }
               §§goto(addr111);
            }
            addr98:
            §§goto(addr99);
            §§push(_loc2_);
         }
         param1.channel.soundTransform = this._soundTransform;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            param1.channel.addEventListener(Event.SOUND_COMPLETE,this.handleSFXcomplete);
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr67);
            }
            else
            {
               §§goto(addr98);
            }
         }
         §§goto(addr103);
      }
      
      private function stopSound(param1:String, param2:Boolean) : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc3_:Vector.<SoundVo> = null;
         var _loc4_:SoundVo = null;
         var _loc5_:* = 0;
         for each(_loc3_ in this._soundsSFX)
         {
            if(!_loc10_)
            {
               var _loc8_:int = 0;
               if(_loc11_)
               {
                  var _loc9_:* = _loc3_;
                  loop1:
                  while(true)
                  {
                     for each(_loc4_ in _loc9_)
                     {
                        if(_loc4_.type != param1)
                        {
                           continue loop1;
                        }
                        if(!_loc11_)
                        {
                           continue loop1;
                        }
                        §§push(int(this._soundsSFX[_loc4_.type].indexOf(_loc4_)));
                        if(_loc11_ || Boolean(param1))
                        {
                           _loc5_ = §§pop();
                           addr134:
                           if(_loc11_)
                           {
                              if(_loc4_.channel)
                              {
                                 if(!(_loc10_ && Boolean(param1)))
                                 {
                                    _loc4_.channel.stop();
                                    if(_loc10_ && Boolean(this))
                                    {
                                       continue loop1;
                                    }
                                 }
                              }
                              §§push(_loc5_);
                           }
                           if(!param2)
                           {
                              if(_loc11_)
                              {
                                 break loop1;
                              }
                           }
                           continue loop1;
                        }
                        if(§§pop() != -1)
                        {
                           if(!(_loc10_ && Boolean(this)))
                           {
                              this._soundsSFX[_loc4_.type].splice(_loc5_,1);
                              if(_loc10_ && param2)
                              {
                              }
                           }
                           break loop1;
                        }
                        §§goto(addr134);
                     }
                  }
                  return;
               }
            }
         }
      }
      
      private function handleSFXcomplete(param1:Object) : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc3_:Vector.<SoundVo> = null;
         var _loc4_:SoundVo = null;
         var _loc5_:* = 0;
         var _loc2_:SoundChannel = param1.target as SoundChannel;
         for each(_loc3_ in this._soundsSFX)
         {
            if(_loc11_ || Boolean(this))
            {
               var _loc8_:int = 0;
               if(!(_loc10_ && Boolean(param1)))
               {
                  var _loc9_:* = _loc3_;
                  loop1:
                  while(true)
                  {
                     for each(_loc4_ in _loc9_)
                     {
                        if(_loc4_.channel !== _loc2_)
                        {
                           continue loop1;
                        }
                        if(_loc10_)
                        {
                           continue loop1;
                        }
                        §§push(int(this._soundsSFX[_loc4_.type].indexOf(_loc4_)));
                        if(_loc11_ || Boolean(_loc3_))
                        {
                           _loc5_ = §§pop();
                           if(!_loc11_)
                           {
                              addr147:
                              this._soundsSFX[_loc4_.type].splice(_loc5_,1);
                              if(!(_loc10_ && Boolean(param1)))
                              {
                                 §§goto(addr169);
                              }
                           }
                           if(_loc4_.loop)
                           {
                              if(_loc10_)
                              {
                                 continue loop1;
                              }
                              _loc4_.channel = _loc4_.sound.play();
                              if(!(_loc10_ && Boolean(_loc2_)))
                              {
                                 _loc4_.channel.soundTransform = this._soundTransform;
                                 if(!_loc10_)
                                 {
                                    _loc4_.channel.addEventListener(Event.SOUND_COMPLETE,this.handleSFXcomplete);
                                    if(_loc10_ && Boolean(_loc3_))
                                    {
                                    }
                                 }
                              }
                           }
                           else
                           {
                              §§push(_loc5_);
                           }
                           addr169:
                           _loc2_.removeEventListener(Event.SOUND_COMPLETE,this.handleSFXcomplete);
                           if(!_loc10_)
                           {
                              break loop1;
                           }
                           continue loop1;
                           break loop1;
                        }
                        if(§§pop() != -1)
                        {
                           if(_loc10_ && Boolean(param1))
                           {
                              continue loop1;
                           }
                           §§goto(addr147);
                        }
                        §§goto(addr169);
                     }
                  }
                  return;
               }
            }
         }
      }
      
      private function playSound(param1:String, param2:Boolean = false) : void
      {
         var $definition:String;
         var loop:Boolean;
         var currentDomain:ApplicationDomain;
         var soundClass:Class;
         var sound:Sound;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc5_)
         {
            §§push(null);
            if(!(_loc5_ && _loc3_))
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc6_)
               {
                  §§push(§§newactivation());
                  if(!_loc5_)
                  {
                     §§push(null);
                     if(_loc5_)
                     {
                     }
                     §§goto(addr47);
                  }
                  addr69:
                  §§pop().§§slot[2] = param2;
                  §§goto(addr71);
               }
               addr43:
               §§push(§§newactivation());
               if(_loc6_)
               {
               }
               §§goto(addr69);
            }
            §§pop().§§slot[4] = §§pop();
            if(_loc6_)
            {
               §§goto(addr43);
            }
            §§goto(addr56);
         }
         addr47:
         §§pop().§§slot[5] = §§pop();
         if(!(_loc5_ && param2))
         {
            addr56:
            §§push(§§newactivation());
            if(!(_loc5_ && Boolean(param1)))
            {
               §§pop().§§slot[1] = param1;
               if(_loc6_)
               {
                  §§push(§§newactivation());
               }
            }
         }
         try
         {
            addr71:
            if(!this._soundFilesLoaded)
            {
               if(_loc6_)
               {
                  return;
               }
            }
            else
            {
               §§push(§§newactivation());
               if(_loc6_ || Boolean(param1))
               {
                  §§pop().§§slot[3] = ApplicationDomain.currentDomain;
                  if(!_loc5_)
                  {
                     §§push(§§newactivation());
                     if(_loc5_ && Boolean(this))
                     {
                     }
                     addr128:
                     §§pop().§§slot[5] = new soundClass();
                     addr127:
                     if(_loc6_)
                     {
                        this.addSFXchannel(sound,$definition,loop);
                     }
                  }
               }
               §§push(§§newactivation());
               if(!_loc5_)
               {
                  §§pop().§§slot[4] = §§pop().§§slot[3].getDefinition($definition) as Class;
                  if(!_loc5_)
                  {
                     §§goto(addr127);
                     §§push(§§newactivation());
                  }
               }
               §§goto(addr128);
            }
         }
         catch(error:Error)
         {
            CityramaLogger.logger.fatal(error.message);
         }
         null;
      }
      
      private function cueSound(param1:Array) : void
      {
         var array:Array;
         var lenght:Number;
         var currentDomain:ApplicationDomain;
         var str:String;
         var soundClass:Class;
         var sound:Class;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(§§newactivation());
         if(_loc6_)
         {
            §§pop().§§slot[2] = NaN;
            if(_loc6_ || _loc3_)
            {
               §§push(§§newactivation());
               if(_loc6_)
               {
                  §§push(null);
                  if(!(_loc5_ && _loc3_))
                  {
                     §§pop().§§slot[3] = §§pop();
                     if(_loc5_)
                     {
                     }
                     addr84:
                     array = param1;
                     try
                     {
                        addr86:
                        if(!this._soundFilesLoaded)
                        {
                           if(!_loc5_)
                           {
                              return;
                           }
                           addr107:
                           §§push(§§newactivation());
                        }
                        else
                        {
                           §§push(§§newactivation());
                           if(!_loc5_)
                           {
                              §§pop().§§slot[2] = 0;
                              if(_loc6_ || Boolean(param1))
                              {
                                 §§goto(addr107);
                              }
                              addr261:
                           }
                        }
                        §§pop().§§slot[3] = ApplicationDomain.currentDomain;
                        if(!_loc5_)
                        {
                           var _loc3_:int = 0;
                           if(!_loc5_)
                           {
                              var _loc4_:* = array;
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 while(§§hasnext(_loc4_,_loc3_))
                                 {
                                    §§push(§§newactivation());
                                    if(!(_loc5_ && _loc2_))
                                    {
                                       §§pop().§§slot[4] = §§nextvalue(_loc3_,_loc4_);
                                       if(!(_loc5_ && Boolean(param1)))
                                       {
                                          §§push(§§newactivation());
                                          if(_loc6_ || _loc2_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc6_ || _loc2_)
                                             {
                                                §§pop().§§slot[5] = §§pop().§§slot[3].getDefinition(str) as Class;
                                                if(_loc6_ || Boolean(this))
                                                {
                                                   §§push(§§newactivation());
                                                   if(_loc6_)
                                                   {
                                                   }
                                                }
                                             }
                                             addr195:
                                             §§pop().§§slot[6] = new §§pop().§§slot[5]();
                                             if(_loc5_ && _loc2_)
                                             {
                                             }
                                          }
                                          §§push(§§newactivation());
                                          if(_loc6_)
                                          {
                                             §§goto(addr195);
                                          }
                                          addr208:
                                          §§push(§§pop().§§slot[2]);
                                          if(!_loc5_)
                                          {
                                             §§push(§§pop() + Sound(soundClass).length);
                                          }
                                          §§pop().§§slot[2] = §§pop();
                                          if(!(_loc6_ || Boolean(param1)))
                                          {
                                             continue;
                                          }
                                       }
                                       §§push(§§newactivation());
                                    }
                                    §§goto(addr208);
                                    §§push(§§newactivation());
                                 }
                                 addr250:
                              }
                              while(true)
                              {
                                 §§push(TweenMax);
                                 §§push(lenght);
                                 if(!(_loc5_ && _loc2_))
                                 {
                                    §§push(§§pop() - Sound(soundClass).length);
                                 }
                                 §§pop().delayedCall(§§pop(),this.addSFXchannel,[sound,str]);
                                 §§goto(addr250);
                              }
                           }
                        }
                        §§goto(addr261);
                     }
                     catch(error:Error)
                     {
                        CityramaLogger.logger.fatal(error.message);
                     }
                     return;
                     addr83:
                  }
                  addr71:
                  §§pop().§§slot[5] = §§pop();
                  if(_loc6_)
                  {
                     addr75:
                     §§push(§§newactivation());
                     if(_loc5_)
                     {
                     }
                     §§goto(addr84);
                  }
                  §§goto(addr83);
               }
               addr63:
               §§push(null);
               if(!(_loc5_ && _loc2_))
               {
                  §§goto(addr71);
               }
               §§pop().§§slot[6] = §§pop();
               if(_loc6_)
               {
                  §§goto(addr84);
               }
               §§goto(addr86);
            }
            §§push(§§newactivation());
            if(_loc6_)
            {
               §§push(null);
               if(!_loc5_)
               {
                  §§pop().§§slot[4] = §§pop();
                  if(_loc6_ || Boolean(param1))
                  {
                     §§push(§§newactivation());
                     if(_loc5_)
                     {
                     }
                     §§goto(addr84);
                  }
                  §§goto(addr75);
               }
               §§goto(addr71);
            }
         }
         §§goto(addr63);
         §§push(null);
      }
      
      public function playBounce() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this.playSound("CursorClick03");
         }
      }
      
      public function playMysteryUnfold() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this.playSound("MysteryBuildingUnfold");
         }
      }
      
      public function playButtonClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.playSound("CursorClick01");
         }
      }
      
      public function playCollect() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.playSound("CollectCoin");
         }
      }
      
      public function playLevelUp() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.playSound("LevelUp03");
         }
      }
      
      public function playRentCollectorActivate() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this.playSound("RentCollectorActivate");
         }
      }
      
      public function playBuildingClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.playSound("CursorClick03");
         }
      }
      
      public function playStreetBuild() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.playSound("RoadBuilt01");
         }
      }
      
      public function playCollectXP() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this.playSound("CollectXP");
         }
      }
      
      public function playBuildingDemolition() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.playSound("DemolitionBuilding");
         }
      }
      
      public function playInaugurateResidential() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.playSound("ResidentInaugurate");
         }
      }
      
      public function playBoulderDemolition(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1;
         if(!_loc4_)
         {
            §§push(ServerTagConstants.TREE);
            if(_loc3_)
            {
               §§push(_loc2_);
               if(_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(0);
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                     else
                     {
                        addr98:
                        §§push(1);
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(ServerTagConstants.ROCK);
                     if(_loc4_)
                     {
                     }
                     addr104:
                     §§push(_loc2_);
                  }
                  §§goto(addr126);
               }
               addr105:
               if(§§pop() !== §§pop())
               {
                  §§push(3);
               }
               §§goto(addr126);
            }
            §§push(_loc2_);
            if(!_loc4_)
            {
               if(§§pop() === §§pop())
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§goto(addr98);
                  }
                  §§goto(addr126);
               }
               else
               {
                  §§goto(addr104);
                  §§push(ServerTagConstants.SHRUBBERY);
               }
            }
            §§goto(addr105);
         }
         §§push(2);
         if(_loc3_ || Boolean(this))
         {
         }
         addr126:
         switch(§§pop())
         {
            case 0:
               this.playSound("TreeDemolish");
               if(_loc3_)
               {
                  return;
               }
               break;
            case 1:
               this.playSound("RockDemolish");
               if(_loc3_)
               {
                  return;
               }
               break;
            case 2:
               this.playSound("ShrubberyDemolish");
               if(_loc3_)
               {
                  return;
               }
            default:
               this.playSound("DemolitionBoulder");
         }
      }
      
      public function playProductionBox() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.playSound("ProductionBox");
         }
      }
      
      public function playConstruction() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this.playSound("ConstructionBuilding");
         }
      }
      
      public function playQuestReward() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.playSound("QuestReward");
         }
      }
      
      public function playQuestNew() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.playSound("QuestNew");
         }
      }
      
      public function playRCSpend() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            this.playSound("SpendRC");
         }
      }
      
      public function playEnergyUp() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this.playSound("EnergyUp");
         }
      }
      
      public function playEnergyDown() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.playSound("EnergyDown");
         }
      }
      
      public function playMoodUp() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.playSound("MoodUp");
         }
      }
      
      public function playMoodDown() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this.playSound("MoodDown");
         }
      }
      
      public function playBoosterSparkle() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.playSound("BoosterSparkle");
         }
      }
      
      public function playBoosterUnwrap() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.playSound("BoosterUnwrap");
         }
      }
      
      public function playEmergencyFail() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.playSound("EmergencyFail");
         }
      }
      
      public function playEmergencySuccess() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.playSound("EmergencySuccess");
         }
      }
      
      public function playSirenFire() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.playSound("SirenFire",true);
         }
      }
      
      public function stopSirenFire() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this.stopSound("SirenFire",true);
         }
      }
      
      public function playMumble() : void
      {
      }
      
      public function playSirenPolice() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.playSound("SirenPolice",true);
         }
      }
      
      public function stopSirenPolice() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.stopSound("SirenPolice",true);
         }
      }
      
      public function playTVSwitch() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this.playSound("TVSwitch");
         }
      }
      
      public function playTVTicker() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.playSound("TVTicker");
         }
      }
      
      public function playAlarmGeneral() : void
      {
      }
      
      public function playSirenAmbulance() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.playSound("SirenAmbulance",true);
         }
      }
      
      public function stopSirenAmbulance() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.stopSound("SirenAmbulance",true);
         }
      }
      
      public function playBossterFanfare() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.playSound("BossterFanfare");
         }
      }
      
      public function playEmergencyCitizenSound(param1:String) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1;
         if(_loc4_ || Boolean(param1))
         {
            §§push(ServerTagConstants.FIRE_DEPARTMENT);
            if(_loc4_ || Boolean(_loc2_))
            {
               §§push(_loc2_);
               if(!_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(0);
                        if(_loc3_)
                        {
                           addr133:
                        }
                     }
                     §§goto(addr138);
                  }
                  else
                  {
                     §§push(ServerTagConstants.POLICE_DEPARTMENT);
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(_loc2_);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 §§push(1);
                                 if(_loc3_ && Boolean(param1))
                                 {
                                 }
                              }
                              §§goto(addr138);
                           }
                           else
                           {
                              §§push(ServerTagConstants.HOSPITAL);
                           }
                        }
                     }
                  }
               }
               §§goto(addr124);
            }
            addr124:
            if(§§pop() !== §§pop())
            {
               §§push(3);
            }
            addr138:
            switch(§§pop())
            {
               case 0:
                  this.playSirenFire();
                  if(_loc4_ || Boolean(this))
                  {
                     break;
                  }
                  addr31:
                  break;
               case 1:
                  this.playSirenPolice();
                  if(_loc3_)
                  {
                     addr42:
                     break;
                  }
                  §§goto(addr31);
                  break;
               case 2:
                  this.playSirenAmbulance();
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr42);
                  }
            }
            return;
            §§push(_loc2_);
         }
         §§push(2);
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr133);
         }
         §§goto(addr138);
      }
      
      public function stopEmergencyCitizenSoundByCitizenID(param1:String) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1;
         if(_loc4_ || _loc3_)
         {
            §§push("emergency_firetruck");
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(_loc2_);
               if(!(_loc3_ && Boolean(this)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(0);
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                     else
                     {
                        addr115:
                        §§push(1);
                        if(_loc3_)
                        {
                           addr130:
                        }
                     }
                  }
                  else
                  {
                     §§push("emergency_policecar");
                     if(_loc3_ && Boolean(_loc2_))
                     {
                     }
                     addr120:
                     §§push(_loc2_);
                  }
                  §§goto(addr135);
               }
               addr121:
               if(§§pop() !== §§pop())
               {
                  §§push(3);
               }
               §§goto(addr135);
            }
            §§push(_loc2_);
            if(!_loc3_)
            {
               if(§§pop() === §§pop())
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr115);
                  }
                  §§goto(addr135);
               }
               else
               {
                  §§goto(addr120);
                  §§push("emergency_ambulance");
               }
            }
            §§goto(addr121);
         }
         §§push(2);
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr130);
         }
         addr135:
         switch(§§pop())
         {
            case 0:
               this.stopSirenFire();
               if(_loc4_ || _loc3_)
               {
                  break;
               }
               addr36:
               break;
            case 1:
               this.stopSirenPolice();
               if(!(_loc4_ || _loc3_))
               {
                  addr42:
                  break;
               }
               §§goto(addr36);
               break;
            case 2:
               this.stopSirenAmbulance();
               if(!_loc3_)
               {
                  §§goto(addr42);
               }
         }
      }
      
      public function playCityWheelSpinSoundMain() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            this.playSound("CityWheelSpinMain",true);
         }
      }
      
      public function stopCityWheelSpinSoundMain() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.stopSound("CityWheelSpinMain",true);
         }
      }
      
      public function playCityWheelStopSoundMain() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.playSound("CityWheelStopMain");
         }
      }
      
      public function stopCityWheelStopSoundMain() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.stopSound("CityWheelStopMain",true);
         }
      }
      
      public function playCityWheelSpinSoundBuff() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.playSound("CityWheelSpinBuff",true);
         }
      }
      
      public function stopCityWheelSpinSoundBuff() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this.stopSound("CityWheelSpinBuff",true);
         }
      }
      
      public function playCityWheelStopSoundBuff() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this.playSound("CityWheelStopBuff");
         }
      }
      
      public function stopCityWheelStopSoundBuff() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.stopSound("CityWheelStopBuff",true);
         }
      }
      
      public function playCityWheelMainSelected() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.playSound("CityWheelSelectMain");
         }
      }
      
      public function playCityWheelBuffSelected() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this.playSound("CityWheelSelectBuff");
         }
      }
      
      public function playCityWheelRewardSound() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.playSound("CityWheelReward");
         }
      }
      
      public function playChristmasTreeUnwrap() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.playSound("ChristmasTreeUnwrap");
         }
      }
      
      public function playOlympicTorchDrop() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.playSound("OlympicTorch");
         }
      }
   }
}

