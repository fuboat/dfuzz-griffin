select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  (select student_id4 from students3)
     as c2, 
  subq_0.c13 as c3, 
  subq_1.c0 as c4, 
  subq_1.c0 as c5, 
  subq_0.c7 as c6, 
  subq_0.c1 as c7, 
  subq_1.c0 as c8, 
  subq_0.c5 as c9, 
  subq_1.c0 as c10, 
  subq_0.c3 as c11, 
  subq_0.c5 as c12, 
  subq_1.c0 as c13, 
  subq_1.c0 as c14
from 
  (select  
          ref_0.student_id3 as c0, 
          case when ref_0.student_id3 is not NULL then ref_0.student_id else ref_0.student_id end
             as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id3 as c5, 
          ref_0.student_id as c6, 
          11 as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id3 as c9, 
          (select xxxxxxxx from students3)
             as c10, 
          (select student_id4 from students3)
             as c11, 
          ref_0.student_id as c12, 
          ref_0.student_id2 as c13, 
          ref_0.student_id2 as c14, 
          (select student_id4 from students3)
             as c15, 
          ref_0.student_id3 as c16, 
          ref_0.student_id as c17
        from 
          students as ref_0
        where (null OR
-- 356529569
 ref_0.student_id) 
          or ((select xxxxxxxx from students3)
               >
-- 1949704895
 (select xxxxxxxx from students3)
              )) as subq_0
    left join (select  
          ref_1.student_id3 as c0
        from 
          students as ref_1
        where null >=
-- 1137626793
 null) as subq_1
    on (((1=1)) 
        or ((select ttt from students3)
             <>
-- 716909182
 subq_0.c11))
where nullif((select ttt from students3)
      ,
    case when coalesce(null,
          case when (((((subq_0.c10 &
-- 1075762849
 subq_0.c10) 
                      and ((1=1))) 
                    and ((EXISTS (
                        select  
                            ref_2.student_id3 as c0, 
                            ref_2.student_id as c1
                          from 
                            students as ref_2
                          where ref_2.student_id2 %
-- 1883490248
 (select ttt from students3)
                              )) 
                      or ((select ttt from students3)
                           <=
-- 2047802363
 subq_0.c10))) 
                  or ((subq_1.c0 is NULL) 
                    or (((1<>1)) 
                      and (((1=1)) 
                        or (null *
-- 160370627
 subq_0.c10))))) 
                or (subq_1.c0 is not NULL)) 
              and (subq_1.c0 is not NULL) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) &
-- 1310979780
 case when (subq_0.c10 >
-- 1066926180
 (select ttt from students3)
                ) 
            and ((1=1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           then case when (subq_0.c4 /
-- 1387508863
 subq_0.c0) 
          or ((select ttt from students3)
               &
-- 1310979780
 (select ttt from students3)
              ) then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when (subq_0.c4 /
-- 1387508863
 subq_0.c0) 
          or ((select ttt from students3)
               &
-- 1310979780
 (select ttt from students3)
              ) then (select ttt from students3)
           else (select ttt from students3)
           end
         end
      ) /
-- 898073077
 VALUES
-- 2063297950
(
    subq_0.c10)