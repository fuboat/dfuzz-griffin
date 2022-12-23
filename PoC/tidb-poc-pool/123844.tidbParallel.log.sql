select  
  subq_0.c12 as c0, 
  case when subq_0.c12 MOD
-- 1326254146
 nullif((select ttt from students3)
          ,
        null) then subq_0.c4 else subq_0.c4 end
     as c1, 
  subq_0.c8 as c2, 
  subq_0.c8 as c3, 
  subq_0.c11 as c4, 
  subq_0.c10 as c5, 
  subq_0.c8 as c6
from 
  (select  
        ref_10.student_id3 as c0, 
        ref_10.student_id2 as c1, 
        ref_9.student_id2 as c2, 
        ref_0.xxxxxxxx as c3, 
        ref_1.xxxxxxxx as c4, 
        ref_6.student_id3 as c5, 
        ref_5.student_id3 as c6, 
        ref_1.student_id4 as c7, 
        ref_3.student_id4 as c8, 
        ref_5.student_id3 as c9, 
        VALUES
-- 734727551
(
          ref_8.student_id3) as c10, 
        ref_6.student_id2 as c11, 
        ref_10.student_id3 as c12, 
        (select xxxxxxxx from students3)
           as c13, 
        ref_3.student_id4 as c14
      from 
        students3 as ref_0
            inner join students3 as ref_1
            on ((ref_0.student_id4 &
-- 1615167308
 ref_0.student_id4) 
                or (ref_1.student_id4 is NULL))
          right join students3 as ref_2
                  inner join students3 as ref_3
                  on ((select ttt from students3)
                         !=
-- 151476660
 ref_3.student_id4)
                right join students3 as ref_4
                on (ref_3.ttt = ref_4.ttt )
              inner join students as ref_5
                inner join students as ref_6
                  inner join students3 as ref_7
                  on (((1<>1)) 
                      and ((1<>1)))
                on (null AND
-- 1555917759
 ref_7.ttt)
              on ((select ttt from students3)
                     is NULL)
            inner join students as ref_8
                left join students as ref_9
                on (ref_8.student_id3 = ref_9.student_id )
              inner join students as ref_10
              on (ref_10.student_id2 is not NULL)
            on (((ref_3.student_id4 OR
-- 676184447
 ref_2.ttt) 
                  or ((ref_2.ttt =
-- 773273718
 ref_2.xxxxxxxx) 
                    or (ref_5.student_id is not NULL))) 
                or (ref_3.xxxxxxxx >
-- 717637040
 ref_5.student_id2))
          on ((1<>1))
      where ref_9.student_id3 AND
-- 1070196444
 ref_7.ttt) as subq_0
where EXISTS (
  select  
      ref_11.student_id2 as c0, 
      subq_0.c6 as c1, 
      subq_0.c6 as c2
    from 
      students as ref_11
    where case when (1=1) then case when subq_0.c0 *
-- 1988967060
 subq_0.c10 then case when subq_0.c13 =
-- 1177787814
 subq_0.c3 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when subq_0.c13 =
-- 1177787814
 subq_0.c3 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           else case when subq_0.c0 *
-- 1988967060
 subq_0.c10 then case when subq_0.c13 =
-- 1177787814
 subq_0.c3 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when subq_0.c13 =
-- 1177787814
 subq_0.c3 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           end
         ^
-- 1187070491
 null)