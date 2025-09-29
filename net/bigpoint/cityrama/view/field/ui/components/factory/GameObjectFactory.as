package net.bigpoint.cityrama.view.field.ui.components.factory
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.errors.IllegalOperationError;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.controller.EventAssetPackageLoaderFactory;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.ground.vo.PierObjectVo;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.ground.vo.SquareObjectVo;
   import net.bigpoint.cityrama.model.field.ground.vo.StreetObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IBillboardObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IPlaneObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BoulderObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BridgeFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ClientFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ExpansionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.PlayfieldSwitchFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PierObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.PlaneObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.SquareObject;
   import net.bigpoint.cityrama.view.field.ground.ui.components.StreetObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.AcademyFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ActivatorFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.BoulderFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CinemaFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CitySquareFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.DecorationFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.InfrastructureBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.MysteryBuildingFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.PowerplantFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ProductionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ScheduledDropFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ShopFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.TownHallFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardAssetsReferenceHolder;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BridgeFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.ClientFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PlayfieldSwitchFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableDisplayObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableImage;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.services.filePreloadService.FilePreloadService;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeImageLoader;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadService;
   
   public class GameObjectFactory
   {
      private var _filePreloadService:FilePreloadService;
      
      private var _fileRuntimeLoadService:FileRuntimeLoadService;
      
      private var _configTagDict:Dictionary;
      
      public function GameObjectFactory(param1:FilePreloadService, param2:FileRuntimeLoadService, param3:Dictionary)
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(param3)))
         {
            super();
            if(_loc5_ || Boolean(param2))
            {
               this._filePreloadService = param1;
               if(_loc5_)
               {
               }
               §§goto(addr47);
            }
         }
         this._fileRuntimeLoadService = param2;
         if(_loc5_)
         {
            §§goto(addr47);
         }
         addr47:
         this._configTagDict = param3;
      }
      
      private static function getBaseLayerLoaderName(param1:Class) : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1 == ResidentialFieldObject)
            {
               if(_loc2_)
               {
                  §§push("ResidentialBase");
                  if(_loc2_ || _loc3_)
                  {
                     return §§pop();
                  }
                  §§goto(addr86);
               }
            }
            else
            {
               if(param1 == ShopFieldObject)
               {
                  if(_loc2_)
                  {
                     §§push("ShopBase");
                     if(!_loc3_)
                     {
                        return §§pop();
                     }
                     §§goto(addr86);
                  }
                  else
                  {
                     addr307:
                     §§push("SpecialBase");
                     if(_loc2_ || Boolean(param1))
                     {
                        §§goto(addr315);
                     }
                  }
               }
               else
               {
                  if(param1 == ProductionFieldObject)
                  {
                     if(!_loc3_)
                     {
                        §§push("ProductionBase");
                        if(_loc2_ || _loc3_)
                        {
                           return §§pop();
                        }
                     }
                     else
                     {
                        addr251:
                        §§push(param1 == ActivatorFieldObject);
                        if(_loc2_)
                        {
                           addr256:
                           §§push(§§pop());
                           if(_loc2_)
                           {
                              addr259:
                              if(!§§pop())
                              {
                                 if(!(_loc3_ && Boolean(param1)))
                                 {
                                    addr267:
                                    §§pop();
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§push(param1 == CinemaFieldObject);
                                       if(_loc2_ || GameObjectFactory)
                                       {
                                       }
                                    }
                                    §§goto(addr307);
                                 }
                                 addr296:
                                 §§pop();
                                 if(!_loc3_)
                                 {
                                    addr299:
                                    §§push(param1 == ScheduledDropFieldObject);
                                    if(!_loc3_)
                                    {
                                       addr304:
                                       if(§§pop())
                                       {
                                          if(!_loc3_)
                                          {
                                             §§goto(addr307);
                                          }
                                       }
                                       §§push(param1 == ExpansionFieldObject);
                                       if(_loc2_)
                                       {
                                       }
                                       §§goto(addr340);
                                    }
                                 }
                                 addr340:
                                 if(§§pop())
                                 {
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 throw new IllegalOperationError("Not known class");
                                 §§push(param1 == BoulderFieldObject);
                              }
                              §§push(§§pop());
                              if(_loc3_ && GameObjectFactory)
                              {
                              }
                              addr331:
                              if(!§§pop())
                              {
                                 if(_loc3_)
                                 {
                                 }
                              }
                              §§goto(addr340);
                           }
                           addr293:
                           if(!§§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§goto(addr296);
                              }
                           }
                           §§goto(addr304);
                        }
                        §§goto(addr331);
                        §§push(§§pop());
                     }
                     §§goto(addr315);
                  }
                  else
                  {
                     if(param1 == PowerplantFieldObject)
                     {
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§push("PowerplantBase");
                           if(_loc2_ || _loc2_)
                           {
                              addr86:
                              return §§pop();
                           }
                        }
                        §§goto(addr315);
                     }
                     §§push(param1 == InfrastructureBuildingFieldObject);
                     if(!_loc3_)
                     {
                        §§push(§§pop());
                        if(!(_loc3_ && _loc2_))
                        {
                           if(!§§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§pop();
                                 if(_loc2_ || Boolean(param1))
                                 {
                                    §§push(param1 == InfrastructureDecorationFieldObject);
                                    if(_loc3_)
                                    {
                                    }
                                    §§goto(addr267);
                                 }
                                 addr179:
                                 §§push(param1 == TownHallFieldObject);
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    addr189:
                                    §§push(§§pop());
                                    if(_loc2_)
                                    {
                                       if(!§§pop())
                                       {
                                          if(!_loc3_)
                                          {
                                             §§pop();
                                             if(!(_loc3_ && Boolean(param1)))
                                             {
                                                §§push(param1 == CitySquareFieldObject);
                                                if(_loc2_ || _loc3_)
                                                {
                                                }
                                             }
                                             §§goto(addr251);
                                          }
                                       }
                                       §§push(§§pop());
                                       if(_loc2_ || _loc3_)
                                       {
                                          if(!§§pop())
                                          {
                                             if(_loc2_)
                                             {
                                                §§pop();
                                                if(_loc2_)
                                                {
                                                   §§push(param1 == MysteryBuildingFieldObject);
                                                   if(_loc3_ && Boolean(param1))
                                                   {
                                                   }
                                                }
                                                §§goto(addr299);
                                             }
                                             addr248:
                                             §§pop();
                                             if(!_loc3_)
                                             {
                                                §§goto(addr251);
                                             }
                                             §§goto(addr299);
                                          }
                                          §§push(§§pop());
                                          if(_loc3_ && Boolean(param1))
                                          {
                                          }
                                          §§goto(addr293);
                                       }
                                    }
                                    §§goto(addr259);
                                 }
                                 §§goto(addr256);
                              }
                              §§goto(addr251);
                           }
                           if(§§pop())
                           {
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§push("SpecialBase");
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    return §§pop();
                                 }
                                 §§goto(addr150);
                              }
                              else
                              {
                                 §§goto(addr299);
                              }
                           }
                           else if(param1 == DecorationFieldObject)
                           {
                              if(_loc3_)
                              {
                                 §§goto(addr307);
                              }
                              §§goto(addr315);
                           }
                           else
                           {
                              §§push(param1 == AcademyFieldObject);
                              if(_loc2_ || _loc3_)
                              {
                                 §§push(§§pop());
                                 if(_loc2_)
                                 {
                                    if(!§§pop())
                                    {
                                       if(!_loc3_)
                                       {
                                          §§pop();
                                          if(_loc2_)
                                          {
                                             §§goto(addr179);
                                          }
                                          §§goto(addr296);
                                       }
                                       §§goto(addr304);
                                    }
                                    §§goto(addr189);
                                 }
                                 §§goto(addr259);
                              }
                           }
                           §§goto(addr251);
                        }
                        if(!§§pop())
                        {
                           if(_loc2_)
                           {
                              §§goto(addr248);
                           }
                           §§goto(addr267);
                        }
                        §§goto(addr256);
                     }
                  }
                  §§pop();
                  if(_loc2_)
                  {
                     §§goto(addr296);
                  }
                  §§goto(addr304);
               }
               §§goto(addr344);
            }
            addr344:
            return §§pop();
            §§push("");
         }
         §§push("DecorationBase");
         if(!_loc3_)
         {
            addr150:
            return §§pop();
         }
         addr315:
         return §§pop();
      }
      
      public function getBillboardObject(param1:IBillboardObjectVo, param2:EventProxy = null) : BillboardObject
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc7_:BoulderObjectVo = null;
         var _loc3_:BillboardAssetsReferenceHolder = new BillboardAssetsReferenceHolder();
         if(!_loc9_)
         {
            §§push(param1 is BoulderObjectVo);
            if(_loc8_)
            {
               if(§§pop())
               {
                  if(_loc8_ || Boolean(param1))
                  {
                     _loc7_ = param1 as BoulderObjectVo;
                     if(_loc7_.isEventBoulder)
                     {
                        if(!_loc9_)
                        {
                           if(param2)
                           {
                              if(_loc8_)
                              {
                                 _loc3_.mainAsset = new PreloadableDisplayObject(new Sprite(),this._fileRuntimeLoadService.getLoaderForObjectInstance(EventAssetPackageLoaderFactory.SWF_LOADER_EVENT_PREFIX + param2.currentRunningEventQuestGfxId,param2.currentRunningEventQuestGfxId + "_EventBoulder",true,true));
                                 if(_loc8_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                     else
                     {
                        _loc3_.mainAsset = this.generatePreloadContainer("PlayfieldBoulders");
                     }
                  }
               }
               else
               {
                  §§push(param1 is ExpansionFieldObjectVo);
               }
               §§goto(addr123);
            }
            if(§§pop())
            {
               if(_loc8_)
               {
                  _loc3_.mainAsset = this.generatePreloadContainer("PlayfieldExpansions");
                  if(_loc8_ || Boolean(param2))
                  {
                  }
               }
            }
            else
            {
               _loc3_.mainAsset = this.generatePreloadContainer(param1.configPlayfieldItemVo.animatedSwfName);
               if(_loc9_ && Boolean(this))
               {
               }
            }
            §§goto(addr123);
         }
         _loc3_.buildUpAssets = this.generatePreloadContainer("ConstructionSite");
         addr123:
         var _loc4_:Class = ServerTagToClassSelector.getFieldObjectClassByTags(param1.configPlayfieldItemVo,this._configTagDict);
         §§push(getBaseLayerLoaderName(_loc4_));
         if(_loc8_ || Boolean(param1))
         {
            §§push(§§pop());
         }
         var _loc5_:* = §§pop();
         if(_loc5_ != "")
         {
            if(!(_loc9_ && Boolean(param1)))
            {
               _loc3_.basementAsset = this.generatePreloadContainer(_loc5_);
            }
         }
         var _loc6_:BillboardObject = new _loc4_(_loc3_,param1);
         _loc6_.container.mouseEnabled = false;
         return _loc6_;
      }
      
      public function getClientFieldObject(param1:ClientFieldObjectVo) : ClientFieldObject
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:PreloadableDisplayObject = null;
         if(_loc4_)
         {
            §§push(param1 is BridgeFieldObjectVo);
            if(!(_loc5_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc5_)
                  {
                  }
                  addr76:
                  _loc2_ = this.generatePreloadContainer("playfieldSwitchFieldObjects");
                  addr73:
                  if(_loc4_)
                  {
                     return new PlayfieldSwitchFieldObject(_loc2_,param1);
                  }
                  §§goto(addr85);
               }
               addr69:
               §§push(param1 is PlayfieldSwitchFieldObjectVo);
            }
            if(§§pop())
            {
               §§goto(addr73);
            }
            addr85:
            return new ClientFieldObject(_loc2_,param1);
         }
         §§push(this.generatePreloadContainer("Bridge_assets"));
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            _loc2_ = §§pop();
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               return new BridgeFieldObject(_loc2_,param1);
            }
            §§goto(addr69);
         }
         §§goto(addr76);
      }
      
      private function generatePreloadContainer(param1:String) : PreloadableDisplayObject
      {
         return new PreloadableDisplayObject(new Sprite(),this._fileRuntimeLoadService.getLoaderForObjectInstance(param1,param1,true,true));
      }
      
      public function getPlane(param1:IPlaneObjectVo) : IPlaneObject
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:DisplayObject = null;
         var _loc3_:IPlaneObject = null;
         var _loc4_:FileRuntimeImageLoader = null;
         if(!_loc5_)
         {
            if(param1 is PierObjectVo)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  return this.getPier(param1 as PierObjectVo);
               }
            }
            else if(param1.configPlayfieldItemVo.animatedSwfPath.indexOf(".png") == -1)
            {
               if(_loc6_ || Boolean(_loc2_))
               {
               }
               addr100:
               _loc2_ = §§pop().getImage(param1.configPlayfieldItemVo.animatedSwfName);
               §§goto(addr122);
            }
            else
            {
               if(param1.configPlayfieldItemVo.preload != 1)
               {
                  _loc4_ = this._fileRuntimeLoadService.getLoaderForImage(param1.configPlayfieldItemVo.animatedSwfName);
                  _loc2_ = new PreloadableImage(new Sprite(),_loc4_);
               }
               addr122:
               §§push(param1 is StreetObjectVo);
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  §§goto(addr160);
               }
               if(§§pop())
               {
                  addr160:
                  if(§§pop())
                  {
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        _loc3_ = new StreetObject(_loc2_,param1 as StreetObjectVo);
                     }
                     §§goto(addr177);
                  }
                  else
                  {
                     §§push(param1 is SquareObjectVo);
                  }
                  _loc3_ = new SquareObject(_loc2_,param1 as SquareObjectVo);
                  §§goto(addr177);
               }
               else
               {
                  _loc3_ = new PlaneObject(_loc2_,param1 as PlaneObjectVo);
               }
               addr177:
               return _loc3_;
            }
            §§goto(addr100);
            §§push(this._filePreloadService);
         }
         §§push(this._filePreloadService);
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            _loc2_ = §§pop().getObjectInstance(param1.configPlayfieldItemVo.animatedSwfName,param1.configPlayfieldItemVo.animatedSwfName) as DisplayObject;
            if(_loc5_ && Boolean(this))
            {
            }
            §§goto(addr160);
         }
         else
         {
            §§goto(addr100);
         }
      }
      
      public function getPier(param1:PierObjectVo) : IPlaneObject
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:BillboardAssetsReferenceHolder = new BillboardAssetsReferenceHolder();
         if(_loc4_)
         {
            _loc2_.mainAsset = this.generatePreloadContainer(param1.configPlayfieldItemVo.animatedSwfName);
         }
         return new PierObject(_loc2_,param1);
      }
   }
}

