select  
  ref_6.student_id4 as c0, 
  ref_6.ttt as c1, 
  ref_8.ttt as c2, 
  ref_7.xxxxxxxx as c3, 
  ref_1.student_id2 as c4, 
  nullif(ref_0.ttt,
    coalesce(ref_0.ttt,
      SLEEP
-- 1839350741
(
        subq_0.c13))) as c5
from 
  students3 as ref_0
      right join students as ref_1
        right join students as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id OR
-- 1221117890
 (select xxxxxxxx from students3)
                        )
                inner join students as ref_4
                  left join students as ref_5
                  on (((select xxxxxxxx from students3)
                           AND
-- 2144167240
 (select ttt from students3)
                          ) 
                      and (58 ||
-- 464563928
 (select ttt from students3)
                          ))
                on ((select ttt from students3)
                       !=
-- 1809908775
 (select ttt from students3)
                      )
              inner join students3 as ref_6
                left join students3 as ref_7
                on (ref_6.xxxxxxxx <=
-- 2122182275
 ref_7.ttt)
              on ((ref_7.ttt MOD
-- 1013137347
 (select xxxxxxxx from students3)
                      ) 
                  and ((1<>1)))
            right join students3 as ref_8
            on ((1=1))
          inner join students as ref_9
          on (ref_6.ttt >
-- 1368047690
 ref_7.xxxxxxxx)
        on (((ref_8.ttt is NULL) 
              and (null XOR
-- 1320295809
 15)) 
            or (EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_4.student_id as c1, 
                  ref_2.student_id as c2, 
                  ref_5.student_id2 as c3, 
                  ref_3.student_id3 as c4, 
                  ref_10.xxxxxxxx as c5, 
                  ref_9.student_id as c6, 
                  ref_2.student_id2 as c7, 
                  ref_10.xxxxxxxx as c8, 
                  ref_10.ttt as c9
                from 
                  students3 as ref_10
                where ((1<>1)) 
                  and (ref_2.student_id3 is NULL))))
      on (ref_0.student_id4 = ref_5.student_id )
    inner join (select  
          (select ttt from students3)
             as c0, 
          ref_12.student_id4 as c1, 
          ref_12.ttt as c2, 
          ref_11.student_id4 as c3, 
          ref_12.student_id4 as c4, 
          ref_11.xxxxxxxx as c5, 
          ref_11.xxxxxxxx as c6, 
          ref_12.ttt as c7, 
          ref_12.student_id4 as c8, 
          ref_11.student_id4 as c9, 
          ref_12.ttt as c10, 
          ref_12.student_id4 as c11, 
          ref_12.xxxxxxxx as c12, 
          ref_11.xxxxxxxx as c13, 
          ref_11.student_id4 as c14, 
          ref_12.student_id4 as c15, 
          ref_11.student_id4 as c16
        from 
          students3 as ref_11
            left join students3 as ref_12
            on ((ref_11.ttt is not NULL) 
                and ((1<>1)))
        where (select student_id3 from students)
             is not NULL) as subq_0
    on (ref_3.student_id3 AND
-- 1413132509
 subq_0.c5)
where (select student_id4 from students3)
     %
-- 2110518776
 SHA2
-- 1988068804
(
    VALUES
-- 419795180
(
      ref_6.xxxxxxxx),
    upper
-- 83716390
(
      subq_0.c7))