select  
  ref_9.ttt as c0, 
  (select student_id4 from students3)
     as c1, 
  (select student_id3 from students)
     as c2, 
  ref_9.ttt as c3, 
  subq_0.c0 as c4, 
  (select student_id4 from students3)
     as c5, 
  ref_10.student_id2 as c6, 
  nullif(char_length
-- 743725716
(
      subq_0.c0),
    ref_9.ttt) as c7, 
  (select xxxxxxxx from students3)
     as c8, 
  ref_9.student_id4 as c9
from 
  (select  
          ref_0.student_id as c0
        from 
          students as ref_0
            right join students as ref_1
                left join students as ref_2
                  right join students3 as ref_3
                  on ((1=1))
                on (((ref_3.xxxxxxxx <=
-- 298374069
 ref_3.ttt) 
                      or (ref_3.student_id4 is not NULL)) 
                    and (ref_1.student_id2 !=
-- 1310057911
 ref_3.xxxxxxxx))
              inner join students3 as ref_4
                inner join students3 as ref_5
                  left join students3 as ref_6
                  on (ref_5.xxxxxxxx = ref_6.xxxxxxxx )
                on (ref_4.xxxxxxxx >=
-- 224170893
 ref_6.ttt)
              on (ref_1.student_id ||
-- 788415147
 ref_6.xxxxxxxx)
            on ((ref_2.student_id3 is NULL) 
                and (ref_1.student_id3 is NULL))
        where EXISTS (
          select  
              ref_8.student_id4 as c0
            from 
              students3 as ref_7
                inner join students3 as ref_8
                on (ref_7.student_id4 = ref_8.student_id4 )
            where ref_7.student_id4 >
-- 835787884
 ref_8.xxxxxxxx)) as subq_0
    right join students3 as ref_9
        left join students as ref_10
        on (null &&
-- 877863828
 ref_9.ttt)
      left join (select  
            ref_11.student_id2 as c0, 
            ref_11.student_id2 as c1, 
            ref_11.student_id3 as c2
          from 
            students as ref_11
          where ref_11.student_id2 is not NULL) as subq_1
      on ((select student_id from students)
             *
-- 939183393
 null)
    on ((ref_9.student_id4 <=
-- 1045862310
 ref_10.student_id3) 
        or (ref_9.student_id4 is not NULL))
where (EXISTS (
    select  
        ref_9.student_id4 as c0, 
        subq_1.c1 as c1, 
        ref_10.student_id3 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        ref_10.student_id as c5
      from 
        (select  
              subq_1.c1 as c0, 
              ref_9.student_id4 as c1, 
              61 as c2
            from 
              students as ref_12
            where (1=1)) as subq_2
      where ref_10.student_id3 >
-- 835787884
 nullif(ref_9.xxxxxxxx,
          ref_9.xxxxxxxx))) 
  and (ref_10.student_id2 LIKE
-- 842217685
 case when subq_1.c1 is not NULL then VALUES
-- 1549678649
(
        ref_9.xxxxxxxx) else VALUES
-- 1549678649
(
        ref_9.xxxxxxxx) end
      )