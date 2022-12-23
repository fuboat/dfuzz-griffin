select  
  case when (ref_9.student_id &&
-- 2114738097
 subq_0.c7) 
      and (ref_9.student_id3 is not NULL) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     as c0, 
  (select student_id3 from students)
     as c1, 
  33 as c2, 
  ref_9.student_id3 as c3, 
  ref_9.student_id2 as c4, 
  33 as c5, 
  49 as c6
from 
  (select  
          ref_6.student_id as c0, 
          ref_6.student_id2 as c1, 
          ref_0.xxxxxxxx as c2, 
          (select student_id2 from students)
             as c3, 
          ref_2.xxxxxxxx as c4, 
          56 as c5, 
          ref_8.student_id2 as c6, 
          (select student_id from students)
             as c7, 
          ref_6.student_id2 as c8, 
          ref_1.student_id4 as c9, 
          ref_7.student_id as c10, 
          nullif(ref_6.student_id,
            ref_5.student_id4) as c11
        from 
          students3 as ref_0
                right join students3 as ref_1
                  right join students3 as ref_2
                  on ((((ref_1.xxxxxxxx is not NULL) 
                          or (ref_2.xxxxxxxx is NULL)) 
                        or ((EXISTS (
                            select  
                                ref_1.xxxxxxxx as c0, 
                                ref_3.xxxxxxxx as c1
                              from 
                                students3 as ref_3
                              where (1<>1))) 
                          and (ref_2.ttt %
-- 608413784
 ref_2.xxxxxxxx))) 
                      and (ref_2.ttt &
-- 1477171087
 ref_1.xxxxxxxx))
                on (((EXISTS (
                        select  
                            ref_1.student_id4 as c0, 
                            ref_1.student_id4 as c1, 
                            ref_1.xxxxxxxx as c2
                          from 
                            students as ref_4
                          where ref_2.student_id4 is NULL)) 
                      and ((1=1))) 
                    or (ref_2.xxxxxxxx ||
-- 114760235
 ref_1.ttt))
              left join students3 as ref_5
                right join students as ref_6
                on (null XOR
-- 1930772757
 ref_5.xxxxxxxx)
              on (ref_6.student_id ||
-- 107734713
 ref_2.ttt)
            inner join students as ref_7
              inner join students as ref_8
              on (ref_8.student_id2 !=
-- 1365180540
 ref_8.student_id)
            on (ref_6.student_id3 = ref_7.student_id )
        where ref_1.xxxxxxxx ||
-- 292423943
 ref_7.student_id2) as subq_0
    inner join students as ref_9
    on (74 ||
-- 639806732
 null)
where ((GREATEST
-- 1267040926
(
        VALUES
-- 103827878
(
          subq_0.c3),
        case when (select ttt from students3)
               &&
-- 959997301
 subq_0.c8 then null else null end
          ) |
-- 2032894977
 case when (select ttt from students3)
             /
-- 771151432
 null then (select ttt from students3)
           else (select ttt from students3)
           end
        ) 
    and (subq_0.c2 %
-- 1100661313
 (select xxxxxxxx from students3)
        )) 
  or (subq_0.c0 !=
-- 783368690
 (select ttt from students3)
      )