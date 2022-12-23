WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    subq_0.c1 as c1
  from 
    (select  
          ref_0.xxxxxxxx as c0, 
          ref_1.student_id as c1, 
          67 as c2, 
          ref_0.student_id4 as c3, 
          ref_3.xxxxxxxx as c4, 
          ref_1.student_id2 as c5, 
          ref_2.student_id2 as c6, 
          ref_0.ttt as c7
        from 
          students3 as ref_0
            inner join students as ref_1
              inner join students as ref_2
                left join students3 as ref_3
                on ((ref_3.ttt MOD
-- 1731633589
 ref_2.student_id) 
                    or (ref_2.student_id MOD
-- 320960150
 ref_3.ttt))
              on ((select student_id4 from students3)
                     is not NULL)
            on (ref_2.student_id3 |
-- 170069814
 ref_2.student_id)
        where ref_3.xxxxxxxx is NULL) as subq_0
  where (subq_0.c3 >
-- 885661683
 subq_0.c2) 
    and ((subq_0.c7 >
-- 2060696876
 subq_0.c7) 
      or ((subq_0.c5 AND
-- 2005412218
 subq_0.c0) 
        and ((subq_0.c7 LIKE
-- 384803585
 (select xxxxxxxx from students3)
              ) 
          and ((subq_0.c7 LIKE
-- 1159303172
 (select student_id4 from students3)
                ) 
            or ((subq_0.c0 >=
-- 576463222
 subq_0.c5) 
              and ((subq_0.c4 <=
-- 105312431
 subq_0.c7) 
                and (subq_0.c7 LIKE
-- 840279858
 subq_0.c7))))))))
select  
    ref_14.xxxxxxxx as c0, 
    ref_18.student_id as c1, 
    ref_8.c0 as c2, 
    ref_18.student_id2 as c3, 
    ref_16.c0 as c4, 
    (select student_id from students)
       as c5, 
    case when ref_18.student_id3 OR
-- 1372805306
 ref_10.student_id then ref_11.student_id2 else ref_11.student_id2 end
       as c6
  from 
    (select  
            (select student_id4 from students3)
               as c0, 
            ref_5.student_id3 as c1
          from 
            jennifer_0 as ref_4
              left join students as ref_5
                inner join jennifer_0 as ref_6
                on (ref_5.student_id = ref_6.c0 )
              on ((ref_6.c0 >
-- 158744475
 null) 
                  and (ref_5.student_id |
-- 391678190
 (select ttt from students3)
                      ))
          where (select ttt from students3)
               LIKE
-- 384803585
 null) as subq_1
      left join students as ref_7
            inner join jennifer_0 as ref_8
              right join students as ref_9
                right join students as ref_10
                  inner join students as ref_11
                  on (ref_10.student_id3 = ref_11.student_id )
                on (ref_11.student_id3 !=
-- 963968244
 (select xxxxxxxx from students3)
                      )
              on (((((((select xxxxxxxx from students3)
                               >
-- 1583312601
 ref_10.student_id2) 
                          and ((1=1))) 
                        and (((((1=1)) 
                              or ((1=1))) 
                            and (EXISTS (
                              select  
                                  12 as c0, 
                                  ref_10.student_id as c1, 
                                  ref_11.student_id as c2, 
                                  ref_10.student_id2 as c3, 
                                  ref_11.student_id as c4, 
                                  ref_11.student_id3 as c5, 
                                  ref_8.c1 as c6
                                from 
                                  students as ref_12
                                where (1=1)))) 
                          or ((1=1)))) 
                      or (null <>
-- 2059395997
 null)) 
                    and ((select ttt from students3)
                         *
-- 737433515
 ref_11.student_id2)) 
                  and ((select xxxxxxxx from students3)
                       >
-- 1102996716
 (select ttt from students3)
                      ))
            on (ref_10.student_id3 ^
-- 1441656060
 (select xxxxxxxx from students3)
                  )
          inner join jennifer_0 as ref_13
            inner join students3 as ref_14
            on ((ref_14.student_id4 =
-- 701230303
 ref_14.student_id4) 
                or (ref_14.ttt ||
-- 1792012142
 ref_14.ttt))
          on (ref_8.c1 = ref_13.c0 )
        left join students as ref_15
              inner join jennifer_0 as ref_16
              on (ref_15.student_id >
-- 158744475
 (select xxxxxxxx from students3)
                    )
            inner join students as ref_17
            on ((select xxxxxxxx from students3)
                   >=
-- 650814258
 (select xxxxxxxx from students3)
                  )
          left join students as ref_18
          on (ref_17.student_id !=
-- 963968244
 null)
        on (ref_16.c0 is not NULL)
      on (ref_14.xxxxxxxx XOR
-- 1496547862
 ref_13.c0)
  where VALUES
-- 556587486
(
      ref_14.ttt) %
-- 1883998716
 atan2
-- 1413117831
(
      ref_14.ttt,
      case when ref_14.xxxxxxxx MOD
-- 1888479950
 (select ttt from students3)
             then ref_14.xxxxxxxx else ref_14.xxxxxxxx end
        )
