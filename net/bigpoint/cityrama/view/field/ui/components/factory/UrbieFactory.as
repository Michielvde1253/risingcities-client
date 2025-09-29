package net.bigpoint.cityrama.view.field.ui.components.factory
{
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.model.urbies.vo.UrbieLifeVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableImage;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableUVObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IGameObject;
   import net.bigpoint.cityrama.view.field.ui.components.urbies.pedestrians.GenericUrbieBottom;
   import net.bigpoint.cityrama.view.field.ui.components.urbies.pedestrians.GenericUrbieTop;
   import net.bigpoint.cityrama.view.field.ui.components.urbies.vehicles.GenericCar;
   import net.bigpoint.cityrama.view.field.ui.components.urbies.vehicles.GenericSheetCar;
   import net.bigpoint.services.filePreloadService.FilePreloadService;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeImageLoader;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadService;
   import net.bigpoint.util.CityramaLogger;
   
   public class UrbieFactory
   {
      private static var _instance:UrbieFactory;
      
      private var _filePreloadService:FilePreloadService;
      
      private var _fileRuntimeLoadService:FileRuntimeLoadService;
      
      private var _animationsClasses:Dictionary;
      
      private var _sheetDictionary:Dictionary;
      
      public function UrbieFactory(param1:FilePreloadService, param2:FileRuntimeLoadService)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            super();
            if(_loc3_)
            {
               if(UrbieFactory._instance != null)
               {
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               this._filePreloadService = param1;
               if(!_loc4_)
               {
                  this._fileRuntimeLoadService = param2;
                  if(!_loc4_)
                  {
                     this._animationsClasses = new Dictionary();
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     §§goto(addr119);
                  }
                  §§goto(addr76);
               }
            }
            this._animationsClasses["genericcar"] = GenericCar;
            if(_loc3_)
            {
               addr76:
               this._animationsClasses["genericurbietop"] = GenericUrbieTop;
               if(!(_loc4_ && Boolean(this)))
               {
                  this._animationsClasses["genericurbiebottom"] = GenericUrbieBottom;
                  if(_loc3_)
                  {
                     this._animationsClasses["genericsheetcar"] = GenericSheetCar;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr119);
               }
               this._sheetDictionary = new Dictionary(true);
               §§goto(addr119);
            }
            addr119:
            return;
         }
         throw new Error("SingletonError::UrbieFactory");
      }
      
      public static function init(param1:FilePreloadService, param2:FileRuntimeLoadService) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            UrbieFactory._instance = new UrbieFactory(param1,param2);
         }
      }
      
      public static function get instance() : UrbieFactory
      {
         return UrbieFactory._instance;
      }
      
      public function getUrbie(param1:UrbieLifeVo) : IGameObject
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:Class = null;
         var _loc3_:Sprite = null;
         var _loc4_:IGameObject = null;
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            if(this._animationsClasses[param1.config.animationClass] != null)
            {
            }
            §§goto(addr105);
         }
         _loc2_ = this._animationsClasses[param1.config.animationClass];
         _loc3_ = this.generateContainer(param1);
         if(!(_loc5_ && Boolean(param1)))
         {
            if(_loc3_ == null)
            {
               if(!_loc5_)
               {
                  CityramaLogger.logger.fatal("UrbieFactory:: URBIE NOT FOUND :: ",param1.config.citizenID);
                  if(_loc5_)
                  {
                  }
               }
               return null;
            }
         }
         _loc4_ = new _loc2_(_loc3_,param1);
         if(_loc6_ || Boolean(this))
         {
            return IGameObject(_loc4_);
         }
         addr105:
         return null;
      }
      
      private function generateContainer(param1:UrbieLifeVo) : Sprite
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeImageLoader = null;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§push(param1.config);
            if(_loc4_ || Boolean(_loc2_))
            {
               §§push(§§pop().sheetPath);
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     §§push(§§pop());
                     if(_loc4_)
                     {
                        if(§§pop())
                        {
                           if(_loc4_)
                           {
                              §§pop();
                              if(_loc4_ || Boolean(this))
                              {
                              }
                              return new PreloadableUVObject(new Sprite(),param1.config.sheetPath,param1.config.texturePath,param1.config.lightingPath,this._fileRuntimeLoadService);
                              addr105:
                           }
                           addr194:
                           addr195:
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                              }
                           }
                           §§goto(addr212);
                        }
                        addr73:
                        §§push(§§pop());
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           addr102:
                           if(§§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§pop();
                                 if(!_loc3_)
                                 {
                                    §§push(param1.config);
                                    if(_loc3_)
                                    {
                                    }
                                    addr179:
                                    §§push(§§pop().texturePath);
                                    if(_loc4_)
                                    {
                                       §§push(!§§pop());
                                       if(_loc4_)
                                       {
                                          §§push(§§pop());
                                          if(_loc3_ && Boolean(_loc2_))
                                          {
                                          }
                                          addr212:
                                          if(§§pop())
                                          {
                                             addr213:
                                             _loc2_ = this._fileRuntimeLoadService.getLoaderForImage(param1.config.sheetPath);
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                return new PreloadableImage(new Sprite(),_loc2_);
                                             }
                                          }
                                          return null;
                                       }
                                    }
                                    §§goto(addr194);
                                    §§push(!§§pop());
                                 }
                                 §§goto(addr213);
                              }
                              addr167:
                              §§pop();
                              if(!_loc3_)
                              {
                                 §§push(param1.config);
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§goto(addr179);
                                 }
                                 addr203:
                                 §§goto(addr179);
                                 §§push(§§pop().lightingPath);
                              }
                              §§goto(addr203);
                              §§push(param1.config);
                           }
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                                 §§goto(addr105);
                              }
                              else
                              {
                                 §§goto(addr213);
                              }
                           }
                           else
                           {
                              §§push(param1.config);
                              if(_loc4_ || Boolean(param1))
                              {
                                 §§push(§§pop().sheetPath);
                                 if(_loc3_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr179);
                              }
                              §§goto(addr203);
                           }
                           §§goto(addr194);
                        }
                     }
                     addr164:
                     if(§§pop())
                     {
                        if(_loc4_)
                        {
                           §§goto(addr167);
                        }
                     }
                     §§goto(addr194);
                  }
                  §§pop();
                  if(!_loc3_)
                  {
                     §§goto(addr167);
                  }
                  §§goto(addr213);
               }
               addr147:
               §§push(§§pop());
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§pop());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr164);
                  }
                  §§goto(addr195);
               }
               §§goto(addr194);
            }
            addr91:
            §§push(§§pop().lightingPath);
            if(_loc4_)
            {
               §§push(§§pop());
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr102);
               }
               §§goto(addr194);
            }
            §§goto(addr147);
         }
         §§push(param1.config);
         if(_loc4_)
         {
            §§push(§§pop().texturePath);
            if(_loc4_ || Boolean(_loc2_))
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  §§goto(addr73);
               }
               §§goto(addr167);
            }
            §§goto(addr179);
         }
         §§goto(addr91);
      }
      
      public function get sheetDictionary() : Dictionary
      {
         return this._sheetDictionary;
      }
   }
}

